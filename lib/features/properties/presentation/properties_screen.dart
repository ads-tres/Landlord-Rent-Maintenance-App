import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme.dart';
import '../../../core/widgets/async_views.dart';
import '../../../core/widgets/scenes.dart';
import '../../../core/widgets/surfaces.dart';
import '../../../core/widgets/form_sheet.dart';
import '../../../l10n/app_localizations.dart';
import '../data/properties_repository.dart';
import '../domain/property.dart';
import '../../auth/application/auth_controller.dart';
import 'property_detail_screen.dart';

/// Which property the Units tab shows; the first one until another is picked.
class SelectedProperty extends Notifier<int?> {
  @override
  int? build() => null;

  void set(int? id) => state = id;
}

final selectedPropertyProvider = NotifierProvider<SelectedProperty, int?>(
  SelectedProperty.new,
);

/// The Units tab: every property as a tab, and its units with who has paid.
class PropertiesScreen extends ConsumerWidget {
  const PropertiesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final properties = ref.watch(propertiesProvider);
    final selected = ref.watch(selectedPropertyProvider);
    final caretaker = ref.watch(isCaretakerProvider);

    final actions = [
      CircleAction(
        key: const Key('listingsButton'),
        tooltip: l10n.listings,
        icon: Icons.campaign_outlined,
        onPressed: () => context.push('/listings'),
      ),
      if (!caretaker)
        CircleAction(
          key: const Key('addPropertyFab'),
          tooltip: l10n.addProperty,
          icon: Icons.add,
          onPressed: () => _add(context, ref),
        ),
    ];

    final items = properties.value;
    if (items != null && items.isNotEmpty) {
      final shown =
          items.where((p) => p.id == selected).firstOrNull ?? items.first;
      return PropertyDetailScreen(
        // A new page per property, so the chosen unit doesn't carry over.
        key: ValueKey(shown.id),
        propertyId: shown.id,
        actions: actions,
        tabs: LineTabs<int>(
          selected: shown.id,
          onSelected: ref.read(selectedPropertyProvider.notifier).set,
          tabs: [
            for (final p in items)
              LineTab(
                p.id,
                p.name,
                key: Key('property-${p.id}'),
                icon: Scene.forUnits(p.unitsCount) == Scene.building
                    ? Icons.apartment
                    : Icons.holiday_village_outlined,
              ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: TabAppBar(title: l10n.navProperties, actions: actions),
      body: properties.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => ErrorView(
          error: e,
          onRetry: () => ref.invalidate(propertiesProvider),
        ),
        data: (_) => ListView(
          padding: const EdgeInsets.all(AppTheme.edgeSpace),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppTheme.radius),
              child: const SizedBox(
                height: 200,
                child: ScenePicture(Scene.houses),
              ),
            ),
            const SizedBox(height: 20),
            Text(l10n.propertiesEmpty, textAlign: TextAlign.center),
            if (!caretaker) ...[
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () => _add(context, ref),
                child: Text(l10n.addProperty),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Shows the new property, where the rooms are added next.
  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final property = await addProperty(context, ref);
    if (property != null && context.mounted) {
      ref.read(selectedPropertyProvider.notifier).set(property.id);
    }
  }
}

/// The "Add property" form. Returns the new property, or null if it was closed.
Future<Property?> addProperty(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context);
  final name = TextEditingController();
  final subCity = TextEditingController();
  final woreda = TextEditingController();
  final address = TextEditingController();

  Property? created;
  await showFormSheet(
    context,
    FormSheet(
      title: l10n.addProperty,
      onSave: () async => created = await ref
          .read(propertiesRepositoryProvider)
          .create(
            name: name.text.trim(),
            subCity: subCity.text.trim(),
            woreda: woreda.text.trim(),
            address: address.text.trim(),
          ),
      fieldsBuilder: (context, errors) => [
        TextFormField(
          controller: name,
          autofocus: true,
          decoration: InputDecoration(
            labelText: l10n.propertyName,
            hintText: l10n.propertyNameHint,
            errorText: errors['name'],
          ),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? l10n.required : null,
        ),
        fieldGap,
        Row(
          children: [
            Expanded(
              flex: 3,
              child: TextFormField(
                controller: subCity,
                decoration: InputDecoration(
                  labelText: l10n.subCity,
                  errorText: errors['sub_city'],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: TextFormField(
                controller: woreda,
                decoration: InputDecoration(
                  labelText: l10n.woreda,
                  errorText: errors['woreda'],
                ),
              ),
            ),
          ],
        ),
        fieldGap,
        TextFormField(
          controller: address,
          decoration: InputDecoration(
            labelText: l10n.address,
            errorText: errors['address'],
          ),
        ),
      ],
    ),
  );

  if (created != null) ref.invalidate(propertiesProvider);
  return created;
}
