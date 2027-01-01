import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/locale_controller.dart';
import '../../../core/theme.dart';
import '../../../core/utils/app_dates.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/async_views.dart';
import '../../../core/widgets/brand.dart';
import '../../../core/widgets/surfaces.dart';
import '../../../l10n/app_localizations.dart';
import '../../leases/data/leases_repository.dart';
import '../../leases/domain/charge.dart';
import '../../leases/presentation/status_chips.dart';
import '../../leases/presentation/charge_labels.dart';
import '../../home/presentation/sync_screen.dart';
import '../../payments/application/pending_payments.dart';
import '../../payments/presentation/choose_lease_sheet.dart';
import '../../payments/presentation/paste_sms_sheet.dart';
import '../../payments/presentation/pending_payment_tile.dart';
import '../../auth/application/auth_controller.dart';
import 'bulk_reminder_sheet.dart';

/// Which month the rent list shows (first day of the month).
class RentMonth extends Notifier<DateTime> {
  @override
  DateTime build() {
    final now = DateTime.now();
    return DateTime(now.year, now.month);
  }

  void previous() => state = DateTime(state.year, state.month - 1);
  void next() => state = DateTime(state.year, state.month + 1);
}

final rentMonthProvider = NotifierProvider<RentMonth, DateTime>(RentMonth.new);

/// null = all; otherwise one of unpaid, late, partial, paid.
class RentFilter extends Notifier<String?> {
  @override
  String? build() => null;

  void set(String? value) => state = value;
}

final rentFilterProvider = NotifierProvider<RentFilter, String?>(
  RentFilter.new,
);

/// All charges for the selected month; filtering happens on the device so totals stay complete.
final monthChargesProvider = FutureProvider.autoDispose<List<Charge>>((ref) {
  final month = ref.watch(rentMonthProvider);
  return ref.watch(leasesRepositoryProvider).charges(period: periodOf(month));
});

/// This month's charges, whatever month the Payments tab shows: who has paid, unit by unit.
final currentMonthChargesProvider = FutureProvider.autoDispose<List<Charge>>(
  (ref) => ref
      .watch(leasesRepositoryProvider)
      .charges(period: periodOf(DateTime.now())),
);

bool matchesFilter(Charge c, String? filter) => switch (filter) {
  null => true,
  'unpaid' => c.status != ChargeStatus.paid,
  _ => c.status.name == filter,
};

class RentScreen extends ConsumerWidget {
  const RentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = ref.watch(localeControllerProvider).languageCode;
    final dates = ref.watch(appDatesProvider);
    final month = ref.watch(rentMonthProvider);
    final filter = ref.watch(rentFilterProvider);
    final charges = ref.watch(monthChargesProvider);
    final pending = ref.watch(pendingPaymentsProvider).value ?? const [];

    final filters = <String?, String>{
      null: l10n.filterAll,
      'unpaid': l10n.filterUnpaid,
      'late': l10n.statusLate,
      'partial': l10n.statusPartial,
      'paid': l10n.statusPaid,
    };

    return Scaffold(
      appBar: TabAppBar(
        title: l10n.navRent,
        actions: [
          if (!ref.watch(isCaretakerProvider))
            CircleAction(
              key: const Key('bulkRemindAction'),
              tooltip: l10n.remindAllWhoOwe,
              icon: Icons.campaign_outlined,
              onPressed: () => showBulkReminderSheet(context, month),
            ),
          CircleAction(
            key: const Key('pasteSmsAction'),
            tooltip: l10n.pasteSms,
            icon: Icons.content_paste_go,
            onPressed: () => logPaymentFromSms(context, ref),
          ),
          CircleAction(
            key: const Key('recordPaymentAction'),
            tooltip: l10n.logPayment,
            icon: Icons.add,
            filled: true,
            onPressed: () => recordPayment(context),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                IconButton(
                  key: const Key('previousMonth'),
                  onPressed: ref.read(rentMonthProvider.notifier).previous,
                  icon: const Icon(Icons.chevron_left, color: AppTheme.ink),
                ),
                Expanded(
                  child: Text(
                    dates.month(month),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                IconButton(
                  key: const Key('nextMonth'),
                  onPressed: ref.read(rentMonthProvider.notifier).next,
                  icon: const Icon(Icons.chevron_right, color: AppTheme.ink),
                ),
              ],
            ),
          ),
          Expanded(
            child: charges.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => ErrorView(
                error: e,
                onRetry: () => ref.invalidate(monthChargesProvider),
              ),
              data: (items) {
                final due = items.fold<int>(0, (s, c) => s + c.amountDue);
                final paid = items.fold<int>(0, (s, c) => s + c.amountPaid);
                final shown = items
                    .where((c) => matchesFilter(c, filter))
                    .toList();
                final text = Theme.of(context).textTheme;

                return RefreshIndicator(
                  onRefresh: () async {
                    await syncAll(ref);
                    return ref.refresh(monthChargesProvider.future);
                  },
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(
                      AppTheme.edgeSpace,
                      4,
                      AppTheme.edgeSpace,
                      24,
                    ),
                    children: [
                      CollectedHeader(
                        collected: paid,
                        due: due,
                        locale: locale,
                      ),
                      if (due > paid)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            spacing: 12,
                            children: [
                              Text(
                                l10n.stillOwing,
                                style: text.bodyMedium?.copyWith(
                                  color: AppTheme.slate,
                                ),
                              ),
                              Text(
                                formatBirr(due - paid, locale: locale),
                                style: text.titleSmall?.copyWith(
                                  fontSize: 15,
                                  color: AppTheme.owing,
                                ),
                              ),
                            ],
                          ),
                        ),
                      if (pending.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: RowsCard(
                            children: [
                              for (final p in pending)
                                PendingPaymentTile(payment: p),
                            ],
                          ),
                        ),
                      const SizedBox(height: 12),
                      LineTabs<String?>(
                        selected: filter,
                        onSelected: ref.read(rentFilterProvider.notifier).set,
                        tabs: [
                          for (final e in filters.entries)
                            LineTab(
                              e.key,
                              e.value,
                              key: Key('filter-${e.key ?? 'all'}'),
                              count: items
                                  .where((c) => matchesFilter(c, e.key))
                                  .length,
                            ),
                        ],
                      ),
                      if (shown.isEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 48),
                          child: EmptyView(
                            message: l10n.chargesEmpty,
                            icon: Icons.receipt_long_outlined,
                          ),
                        )
                      else
                        RowsCard(
                          children: [
                            for (final c in shown) _ChargeRow(charge: c),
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

/// Who owes what. Grows with the text size, so nothing is cut off on phones set to large text.
class _ChargeRow extends ConsumerWidget {
  const _ChargeRow({required this.charge});

  final Charge charge;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = ref.watch(localeControllerProvider).languageCode;
    final dates = ref.watch(appDatesProvider);
    final theme = Theme.of(context);
    final c = charge;

    return InkWell(
      onTap: () => context.push(
        c.status == ChargeStatus.paid
            ? '/leases/${c.leaseId}'
            : '/payments/new?leaseId=${c.leaseId}',
      ),
      onLongPress: () => context.push('/leases/${c.leaseId}'),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            InitialsAvatar(c.tenantName ?? c.unitLabel ?? ''),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    [
                      c.tenantName ?? '',
                      if (c.isUtility) utilityLabel(l10n, c.utilityKind),
                    ].join(' · '),
                    style: theme.textTheme.titleSmall,
                  ),
                  Text(
                    [
                      [
                        c.unitLabel,
                        c.propertyName,
                      ].whereType<String>().join(' · '),
                      c.status == ChargeStatus.late
                          ? l10n.daysLate(c.daysLate)
                          : l10n.dueOn(dates.date(c.dueDate)),
                    ].join('\n'),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.slate,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  formatBirr(
                    c.balance > 0 ? c.balance : c.amountDue,
                    locale: locale,
                  ),
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 6),
                ChargeStatusChip(status: c.status),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
