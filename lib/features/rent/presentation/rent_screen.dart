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
      appBar: AppBar(
        title: Text(l10n.navRent),
        actions: [
          if (!ref.watch(isCaretakerProvider))
            IconButton(
              key: const Key('bulkRemindAction'),
              tooltip: l10n.remindAllWhoOwe,
              icon: const Icon(Icons.campaign_outlined),
              onPressed: () => showBulkReminderSheet(context, month),
            ),
          IconButton(
            key: const Key('pasteSmsAction'),
            tooltip: l10n.pasteSms,
            icon: const Icon(Icons.content_paste_go),
            onPressed: () => logPaymentFromSms(context, ref),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                key: const Key('previousMonth'),
                onPressed: ref.read(rentMonthProvider.notifier).previous,
                icon: const Icon(Icons.chevron_left),
              ),
              SizedBox(
                width: 180,
                child: Text(
                  dates.month(month),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              IconButton(
                key: const Key('nextMonth'),
                onPressed: ref.read(rentMonthProvider.notifier).next,
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
      ),
      body: charges.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => ErrorView(
          error: e,
          onRetry: () => ref.invalidate(monthChargesProvider),
        ),
        data: (items) {
          final due = items.fold<int>(0, (s, c) => s + c.amountDue);
          final paid = items.fold<int>(0, (s, c) => s + c.amountPaid);
          final shown = items.where((c) => matchesFilter(c, filter)).toList();

          return RefreshIndicator(
            onRefresh: () async {
              await syncAll(ref);
              return ref.refresh(monthChargesProvider.future);
            },
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _MonthCard(due: due, paid: paid, locale: locale),
                ),
                for (final p in pending) PendingPaymentTile(payment: p),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      for (final entry in filters.entries)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(entry.value),
                            selected: filter == entry.key,
                            onSelected: (_) => ref
                                .read(rentFilterProvider.notifier)
                                .set(entry.key),
                          ),
                        ),
                    ],
                  ),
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
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: RowsCard(
                      children: [for (final c in shown) _ChargeRow(charge: c)],
                    ),
                  ),
              ],
            ),
          );
        },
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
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
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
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
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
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

/// How much of the month's rent is in, with the three amounts below.
class _MonthCard extends StatelessWidget {
  const _MonthCard({
    required this.due,
    required this.paid,
    required this.locale,
  });

  final int due;
  final int paid;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return HeroCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              _Total(label: l10n.monthTotalDue, amount: due, locale: locale),
              _Total(label: l10n.monthCollected, amount: paid, locale: locale),
              _Total(
                label: l10n.monthOutstanding,
                amount: due - paid,
                locale: locale,
                highlight: due - paid > 0,
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: ExcludeSemantics(
              child: LinearProgressIndicator(
                value: due > 0 ? (paid / due).clamp(0, 1).toDouble() : 0,
                minHeight: 7,
                color: AppTheme.gold,
                backgroundColor: Colors.white.withValues(alpha: .18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Total extends StatelessWidget {
  const _Total({
    required this.label,
    required this.amount,
    required this.locale,
    this.highlight = false,
  });

  final String label;
  final int amount;
  final String locale;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12.5, color: Color(0xFFC4DDD2)),
            ),
            const SizedBox(height: 4),
            FittedBox(
              child: Text(
                formatBirr(amount, locale: locale),
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: highlight ? const Color(0xFFF3CF85) : Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
