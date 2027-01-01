import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/locale_controller.dart';
import '../../../core/theme.dart';
import '../../../core/utils/money.dart';

import '../../../core/widgets/async_views.dart';
import '../../../core/widgets/scene_header.dart';
import '../../../core/widgets/scenes.dart';
import '../../../core/widgets/surfaces.dart';
import '../../../core/widgets/form_sheet.dart';
import '../../../l10n/app_localizations.dart';
import '../data/properties_repository.dart';
import '../domain/property.dart';
import '../domain/unit.dart';
import '../../auth/application/auth_controller.dart';
import '../../leases/domain/charge.dart';
import '../../rent/presentation/rent_screen.dart';

/// A property and its units, door by door: who has paid this month, who hasn't, what is empty.
class PropertyDetailScreen extends ConsumerStatefulWidget {
  const PropertyDetailScreen({
    super.key,
    required this.propertyId,
    this.tabs,
    this.actions = const [],
  });

  final int propertyId;

  /// Switches between properties, on the Units tab. Without it the property's name is shown.
  final Widget? tabs;

  /// Extra buttons at the top.
  final List<Widget> actions;

  @override
  ConsumerState<PropertyDetailScreen> createState() =>
      _PropertyDetailScreenState();
}

class _PropertyDetailScreenState extends ConsumerState<PropertyDetailScreen> {
  /// The occupied unit shown in the bar at the bottom.
  int? _selected;

  int get propertyId => widget.propertyId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final property = ref.watch(propertyProvider(propertyId));
    final caretaker = ref.watch(isCaretakerProvider);
    final p = property.value;
    final charges = ref.watch(currentMonthChargesProvider).value;
    final selected = p?.units
        .where((u) => u.id == _selected && u.activeLease != null)
        .firstOrNull;

    List<Charge>? chargesFor(Unit u) => charges
        ?.where((c) => c.leaseId == u.activeLease?.id)
        .toList(growable: false);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: sceneAppBar(
        actions: [
          ...widget.actions,
          PopupMenuButton<String>(
            key: const Key('propertyMenu'),
            style: CircleAction.circleStyle(),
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
      bottomNavigationBar: selected == null
          ? null
          : _SelectedUnitBar(unit: selected, charges: chargesFor(selected)),
      body: RefreshIndicator(
        onRefresh: () {
          ref.invalidate(currentMonthChargesProvider);
          return ref.refresh(propertyProvider(propertyId).future);
        },
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            SceneHeader(
              scene: Scene.forUnits(p?.units.length ?? p?.unitsCount ?? 6),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppTheme.edgeSpace,
                0,
                AppTheme.edgeSpace,
                32,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (widget.tabs != null) ...[
                    widget.tabs!,
                    const SizedBox(height: 16),
                  ] else if (p != null)
                    Text(p.name, style: text.headlineMedium),
                  ...property.when(
                    loading: () => const [
                      Padding(
                        padding: EdgeInsets.all(32),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ],
                    error: (e, _) => [
                      ErrorView(
                        error: e,
                        onRetry: () =>
                            ref.invalidate(propertyProvider(propertyId)),
                      ),
                    ],
                    data: (p) => _units(p, chargesFor),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _units(Property p, List<Charge>? Function(Unit) chargesFor) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final caretaker = ref.watch(isCaretakerProvider);
    final place = [
      p.location(l10n.woreda),
      p.address ?? '',
    ].where((v) => v.isNotEmpty).join(', ');
    final states = {
      for (final u in p.units) u.id: UnitRent.of(u, chargesFor(u)),
    };
    final billed = states.values.where(
      (s) => s != UnitRent.vacant && s != UnitRent.unknown,
    );
    final paid = billed.where((s) => s == UnitRent.paid).length;
    final vacant = states.values.where((s) => s == UnitRent.vacant).length;

    return [
      if (place.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            place,
            style: text.bodyMedium?.copyWith(color: AppTheme.slate),
          ),
        ),
      if (p.units.isEmpty) ...[
        const SizedBox(height: 24),
        EmptyView(message: l10n.unitsEmpty, icon: Icons.meeting_room_outlined),
      ] else ...[
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          children: [
            Text(
              billed.isEmpty
                  ? l10n.unitsCount(p.units.length)
                  : l10n.paidOfUnits(paid, billed.length),
              style: text.titleLarge,
            ),
            if (vacant > 0)
              Text(
                l10n.vacantCount(vacant),
                style: text.bodyMedium?.copyWith(color: AppTheme.slate),
              ),
          ],
        ),
        const SizedBox(height: 14),
      ],
      LayoutBuilder(
        builder: (context, box) {
          final scaler = MediaQuery.textScalerOf(context);
          final across = (box.maxWidth / scaler.scale(108)).floor().clamp(1, 6);
          return GridView(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: across,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              mainAxisExtent: 32 + scaler.scale(43),
            ),
            children: [
              for (final u in p.units)
                _UnitTile(
                  key: Key('unit-${u.id}'),
                  unit: u,
                  rent: states[u.id]!,
                  selected: u.id == _selected,
                  onTap: u.activeLease != null
                      ? () => setState(() => _selected = u.id)
                      // Only the landlord can create a lease.
                      : caretaker
                      ? null
                      : () => _vacantUnitActions(context, ref, u),
                ),
              if (!caretaker) _AddUnitTile(propertyId: propertyId),
            ],
          );
        },
      ),
    ];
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

/// Where a unit stands on this month's rent and bills.
enum UnitRent {
  paid,

  /// Late, or only partly paid.
  owing,

  /// Billed, but the due date hasn't passed.
  due,
  vacant,

  /// Occupied, but nothing billed this month or the charges didn't load.
  unknown;

  static UnitRent of(Unit unit, List<Charge>? charges) {
    if (unit.activeLease == null) {
      return unit.status == UnitStatus.vacant ? vacant : unknown;
    }
    if (charges == null || charges.isEmpty) return unknown;
    if (charges.every((c) => c.status == ChargeStatus.paid)) return paid;
    return charges.any(
          (c) =>
              c.status == ChargeStatus.late || c.status == ChargeStatus.partial,
        )
        ? owing
        : due;
  }
}

/// One door on the grid.
class _UnitTile extends StatelessWidget {
  const _UnitTile({
    super.key,
    required this.unit,
    required this.rent,
    required this.selected,
    required this.onTap,
  });

  final Unit unit;
  final UnitRent rent;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final owing = rent == UnitRent.owing;
    final vacant = rent == UnitRent.vacant;

    return Semantics(
      selected: selected,
      button: onTap != null,
      child: _DoorFrame(
        color: owing ? AppTheme.peach : Colors.white,
        border: selected
            ? AppTheme.ink
            : owing
            ? const Color(0xFFFFCDB2)
            : vacant
            ? AppTheme.fieldEdge
            : AppTheme.edge,
        width: selected ? 2 : 1,
        dashed: vacant,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    unit.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.titleSmall,
                  ),
                ),
                if (rent == UnitRent.paid)
                  Icon(
                    Icons.check,
                    size: 18,
                    color: AppTheme.green,
                    semanticLabel: l10n.statusPaid,
                  )
                else if (owing)
                  Icon(
                    Icons.circle,
                    size: 11,
                    color: AppTheme.orange,
                    semanticLabel: l10n.unitOwing,
                  ),
              ],
            ),
            Text(
              vacant
                  ? l10n.statusVacant
                  : (unit.activeLease?.tenantName ?? '').split(' ').first,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: text.bodySmall?.copyWith(
                color: owing ? AppTheme.owing : AppTheme.slate,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddUnitTile extends ConsumerWidget {
  const _AddUnitTile({required this.propertyId});

  final int propertyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) => _DoorFrame(
    key: const Key('addUnitTile'),
    color: AppTheme.fog,
    border: AppTheme.fog,
    onTap: () => addUnit(context, ref, propertyId),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.add, size: 22),
        Flexible(
          child: FittedBox(
            child: Text(
              AppLocalizations.of(context).addUnit,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontSize: 14),
            ),
          ),
        ),
      ],
    ),
  );
}

class _DoorFrame extends StatelessWidget {
  const _DoorFrame({
    super.key,
    required this.color,
    required this.border,
    this.width = 1,
    this.dashed = false,
    required this.onTap,
    required this.child,
  });

  final Color color;
  final Color border;
  final double width;
  final bool dashed;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) => CustomPaint(
    foregroundPainter: _DoorBorder(border, width, dashed),
    child: Material(
      color: color,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          child: SizedBox.expand(child: child),
        ),
      ),
    ),
  );
}

class _DoorBorder extends CustomPainter {
  const _DoorBorder(this.color, this.width, this.dashed);

  final Color color;
  final double width;
  final bool dashed;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;
    final outline = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(width / 2),
          const Radius.circular(14),
        ),
      );
    if (!dashed) {
      canvas.drawPath(outline, paint);
      return;
    }
    for (final metric in outline.computeMetrics()) {
      for (var at = 0.0; at < metric.length; at += 7) {
        canvas.drawPath(metric.extractPath(at, at + 4), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DoorBorder old) =>
      old.color != color || old.width != width || old.dashed != dashed;
}

/// Who lives in the chosen unit and what they owe, with the way to their lease.
class _SelectedUnitBar extends ConsumerWidget {
  const _SelectedUnitBar({required this.unit, required this.charges});

  final Unit unit;
  final List<Charge>? charges;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = ref.watch(localeControllerProvider).languageCode;
    final lease = unit.activeLease!;
    final owed = (charges ?? const <Charge>[]).fold(0, (s, c) => s + c.balance);
    final late = (charges ?? const <Charge>[]).fold(
      0,
      (d, c) => c.daysLate > d ? c.daysLate : d,
    );
    return ActionBar(
      title: lease.tenantName ?? unit.label,
      subtitle: owed > 0
          ? [
              '${l10n.monthOutstanding} ${formatBirr(owed, locale: locale)}',
              if (late > 0) l10n.daysLate(late),
            ].join(' · ')
          : [
              unit.label,
              formatBirr(lease.monthlyRent, locale: locale),
            ].join(' · '),
      owing: late > 0,
      action: Row(
        children: [
          IconButton(
            key: Key('unitHistory-${unit.id}'),
            tooltip: l10n.unitHistory,
            icon: const Icon(Icons.history),
            onPressed: () => context.push('/units/${unit.id}/history'),
          ),
          const SizedBox(width: 4),
          FilledButton(
            key: const Key('viewLease'),
            style: FilledButton.styleFrom(minimumSize: const Size(64, 48)),
            onPressed: () => context.push('/leases/${lease.id}'),
            child: Text(l10n.viewLease),
          ),
        ],
      ),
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
