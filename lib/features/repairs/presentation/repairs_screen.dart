import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/offline/outbox.dart';
import '../../../core/theme.dart';
import '../../../core/utils/app_dates.dart';
import '../../../core/widgets/async_views.dart';
import '../../../core/widgets/surfaces.dart';
import '../../../l10n/app_localizations.dart';
import '../../home/presentation/sync_screen.dart';
import '../data/repairs_repository.dart';
import '../domain/repair.dart';
import 'repair_detail_screen.dart';
import 'repair_widgets.dart';

class RepairsScreen extends ConsumerWidget {
  const RepairsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final filter = ref.watch(repairFilterProvider);
    final repairs = ref.watch(repairsProvider);

    final filters = {
      'active': l10n.repairActive,
      'open': l10n.repairOpen,
      'in_progress': l10n.repairInProgress,
      'done': l10n.repairDone,
    };

    return Scaffold(
      appBar: TabAppBar(
        title: l10n.navRepairs,
        actions: [
          CircleAction(
            key: const Key('addRepair'),
            tooltip: l10n.addRepair,
            icon: Icons.add,
            onPressed: () async {
              final created = await context.push<Object?>('/repairs/new');
              if (created != null) ref.invalidate(repairsProvider);
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.edgeSpace),
            child: LineTabs<String>(
              selected: filter,
              onSelected: ref.read(repairFilterProvider.notifier).set,
              tabs: [
                for (final e in filters.entries)
                  LineTab(e.key, e.value, key: Key('repairs-${e.key}')),
              ],
            ),
          ),
          const QueuedEntries(kind: OutboxKind.repair),
          Expanded(
            child: repairs.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => ErrorView(
                error: e,
                onRetry: () => ref.invalidate(repairsProvider),
              ),
              data: (items) {
                if (items.isEmpty) {
                  return EmptyView(
                    message: l10n.repairsEmpty,
                    icon: Icons.handyman_outlined,
                  );
                }
                return RefreshIndicator(
                  onRefresh: () => ref.refresh(repairsProvider.future),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 96),
                    children: [
                      RowsCard(
                        children: [
                          for (final r in items) _RepairRow(repair: r),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _RepairRow extends ConsumerWidget {
  const _RepairRow({required this.repair});

  final Repair repair;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final dates = ref.watch(appDatesProvider);
    final text = Theme.of(context).textTheme;
    final r = repair;
    final next = switch (r.status) {
      RepairStatus.open => RepairStatus.inProgress,
      RepairStatus.inProgress => RepairStatus.done,
      RepairStatus.done => null,
    };

    return InkWell(
      key: Key('repair-${r.id}'),
      onTap: () async {
        await context.push('/repairs/${r.id}');
        ref.invalidate(repairsProvider);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RepairPicture(r.category),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          r.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: text.titleSmall,
                        ),
                      ),
                      const SizedBox(width: 8),
                      RepairStatusChip(status: r.status),
                    ],
                  ),
                  Text(
                    [
                      r.unitLabel,
                      r.propertyName,
                    ].whereType<String>().join(', '),
                    style: text.bodySmall?.copyWith(color: AppTheme.slate),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          [
                            l10n.repairOpenedOn(dates.date(r.openedAt)),
                            if (r.fromTenant) l10n.repairFromTenant,
                            if (r.photosCount > 0) '📷 ${r.photosCount}',
                          ].join(' · '),
                          style: text.bodySmall,
                        ),
                      ),
                      if (next != null) ...[
                        const SizedBox(width: 8),
                        OutlinedButton(
                          key: Key('nextStep-${r.id}'),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(44, 44),
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            textStyle: text.titleSmall?.copyWith(fontSize: 15),
                          ),
                          onPressed: () =>
                              changeRepairStatus(context, ref, r, next),
                          child: Text(
                            next == RepairStatus.done
                                ? l10n.finishRepair
                                : l10n.startRepair,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
