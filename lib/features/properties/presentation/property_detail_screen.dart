import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/locale_controller.dart';
import '../../../core/utils/money.dart';

import '../../../core/widgets/async_views.dart';
import '../../../core/widgets/surfaces.dart';
import '../../../core/widgets/form_sheet.dart';
import '../../../l10n/app_localizations.dart';
import '../data/properties_repository.dart';
import '../domain/unit.dart';
import '../../auth/application/auth_controller.dart';

class PropertyDetailScreen extends ConsumerWidget {
  const PropertyDetailScreen({super.key, required this.propertyId});

  final int propertyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final property = ref.watch(propertyProvider(propertyId));
    final locale = ref.watch(localeControllerProvider).languageCode;
    final caretaker = ref.watch(isCaretakerProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(property.value?.name ?? ''),
        actions: [
          PopupMenuButton<String>(
            key: const Key('propertyMenu'),
            onSelected: (route) =>
                context.push('/properties/$propertyId/$route'),
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'meters',
                child: ListTile(
                  leading: const Icon(Icons.electric_meter_outlined),
                  title: Text(l10n.sharedMeters),
                ),
              ),
              PopupMenuItem(
                value: 'equipment',
                child: ListTile(
                  leading: const Icon(Icons.electrical_services),
                  title: Text(l10n.equipment),
                ),
              ),
              if (!caretaker)
                PopupMenuItem(
                  value: 'expenses',
                  child: ListTile(
                    leading: const Icon(Icons.receipt_long_outlined),
                    title: Text(l10n.expenses),
                  ),
                ),
              PopupMenuItem(
                value: 'announce',
                child: ListTile(
                  leading: const Icon(Icons.campaign_outlined),
                  title: Text(l10n.announce),
                ),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: caretaker
          ? null
          : FloatingActionButton.extended(
              onPressed: () => addUnit(context, ref, propertyId),
              icon: const Icon(Icons.add),
              label: Text(l10n.addUnit),
            ),
      body: property.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => ErrorView(
          error: e,
          onRetry: () => ref.invalidate(propertyProvider(propertyId)),
        ),
        data: (p) => RefreshIndicator(
          onRefresh: () => ref.refresh(propertyProvider(propertyId).future),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
            children: [
              if (p.location(l10n.woreda).isNotEmpty ||
                  (p.address ?? '').isNotEmpty)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.place_outlined),
                  title: Text(
                    p.location(l10n.woreda).isNotEmpty
                        ? p.location(l10n.woreda)
                        : p.address!,
                  ),
                  subtitle:
                      p.location(l10n.woreda).isNotEmpty &&
                          (p.address ?? '').isNotEmpty
                      ? Text(p.address!)
                      : null,
                ),
              if (p.units.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 48),
                  child: EmptyView(
                    message: l10n.unitsEmpty,
                    icon: Icons.meeting_room_outlined,
                  ),
                )
              else
                RowsCard(
                  children: [
                    for (final unit in p.units)
                      ListTile(
                        leading: IconButton(
                          key: Key('unitHistory-${unit.id}'),
                          tooltip: l10n.unitHistory,
                          icon: const Icon(Icons.history),
                          onPressed: () =>
                              context.push('/units/${unit.id}/history'),
                        ),
                        title: Text(unit.label),
                        subtitle: unit.activeLease != null
                            ? Text(
                                [
                                  unit.activeLease!.tenantName ?? '',
                                  formatBirr(
                                    unit.activeLease!.monthlyRent,
                                    locale: locale,
                                  ),
                                ].join(' · '),
                              )
                            // Only the landlord can create a lease.
                            : caretaker
                            ? null
                            : Text(l10n.unitVacantTapToLease),
                        trailing: _StatusChip(status: unit.status),
                        onTap: () => unit.activeLease != null
                            ? context.push('/leases/${unit.activeLease!.id}')
                            : (caretaker
                                  ? null
                                  : _vacantUnitActions(context, ref, unit)),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _vacantUnitActions(
    BuildContext context,
    WidgetRef ref,
    Unit unit,
  ) async {
    final l10n = AppLocalizations.of(context);
    final choice = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.description_outlined),
              title: Text(l10n.addLease),
              onTap: () => Navigator.pop(context, 'lease'),
            ),
            ListTile(
              key: const Key('listUnitAction'),
              leading: const Icon(Icons.campaign_outlined),
              title: Text(
                unit.openListingId != null ? l10n.viewListing : l10n.listUnit,
              ),
              onTap: () => Navigator.pop(context, 'listing'),
            ),
            ListTile(
              leading: const Icon(Icons.history),
              title: Text(l10n.unitHistory),
              onTap: () => Navigator.pop(context, 'history'),
            ),
          ],
        ),
      ),
    );
    if (!context.mounted || choice == null) return;

    if (choice == 'history') {
      await context.push('/units/${unit.id}/history');
    } else if (choice == 'lease') {
      context.push(
        Uri(
          path: '/leases/new',
          queryParameters: {
            'unitId': '${unit.id}',
            'unitLabel': unit.label,
            'propertyId': '$propertyId',
          },
        ).toString(),
      );
    } else if (unit.openListingId != null) {
      await context.push('/listings/${unit.openListingId}');
      ref.invalidate(propertyProvider(propertyId));
    } else {
      await context.push(
        '/listings/new?unitId=${unit.id}&unitLabel=${Uri.encodeQueryComponent(unit.label)}',
      );
      ref.invalidate(propertyProvider(propertyId));
    }
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final UnitStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final vacant = status == UnitStatus.vacant;
    return StatusPill(
      vacant ? l10n.statusVacant : l10n.statusOccupied,
      tone: vacant ? Tone.notice : Tone.good,
    );
  }
}

/// The "Add home" form for one property.
Future<void> addUnit(
  BuildContext context,
  WidgetRef ref,
  int propertyId,
) async {
  final l10n = AppLocalizations.of(context);
  final label = TextEditingController();
  final bedrooms = TextEditingController();

  await showFormSheet(
    context,
    FormSheet(
      title: l10n.addUnit,
      onSave: () async {
        await ref
            .read(propertiesRepositoryProvider)
            .addUnit(
              propertyId,
              label: label.text.trim(),
              bedrooms: int.tryParse(bedrooms.text),
            );
        ref.invalidate(propertyProvider(propertyId));
        ref.invalidate(propertiesProvider);
      },
      onAnother: () {
        final added = label.text.trim();
        label.text = nextUnitLabel(added);
        return l10n.unitAdded(added);
      },
      fieldsBuilder: (context, errors) => [
        TextFormField(
          controller: label,
          autofocus: true,
          decoration: InputDecoration(
            labelText: l10n.unitLabel,
            hintText: l10n.unitLabelHint,
            errorText: errors['label'],
          ),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? l10n.required : null,
        ),
        fieldGap,
        TextFormField(
          controller: bedrooms,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            labelText: l10n.bedrooms,
            errorText: errors['bedrooms'],
          ),
        ),
      ],
    ),
  );
}

/// "Room 1" → "Room 2", "A09" → "A10". Empty when the name doesn't end in a number.
String nextUnitLabel(String label) {
  final number = RegExp(r'\d{1,9}$').firstMatch(label)?[0];
  if (number == null) return '';
  return label.substring(0, label.length - number.length) +
      '${int.parse(number) + 1}'.padLeft(number.length, '0');
}
