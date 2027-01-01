import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/locale_controller.dart';
import '../../core/theme.dart';
import '../../core/utils/money.dart';
import '../../core/widgets/async_views.dart';
import '../../core/widgets/brand.dart';
import '../../core/widgets/scenes.dart';
import '../../core/widgets/surfaces.dart';
import '../../l10n/app_localizations.dart';
import '../arrears/data/arrears_repository.dart';
import '../arrears/domain/arrears.dart';
import '../auth/application/auth_controller.dart';
import '../leases/domain/charge.dart';
import '../onboarding/data/onboarding_repository.dart';
import '../onboarding/presentation/onboarding_screen.dart';
import '../payments/data/payments_repository.dart';
import '../payments/domain/dashboard_summary.dart';
import '../payments/presentation/choose_lease_sheet.dart';
import '../properties/data/properties_repository.dart';
import '../properties/domain/property.dart';
import '../properties/presentation/properties_screen.dart';
import '../rent/presentation/rent_screen.dart';

/// Home screen: this month's money, who still owes, the buildings, and what needs a look.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = ref.watch(localeControllerProvider).languageCode;
    final caretaker = ref.watch(isCaretakerProvider);
    final name = ref.watch(authControllerProvider).value?.name;
    final summary = ref.watch(dashboardProvider);
    final settingUp =
        !caretaker &&
        (ref.watch(onboardingProvider).value?.showOnHome ?? false);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () {
            ref.invalidate(onboardingProvider);
            ref.invalidate(arrearsListProvider);
            ref.invalidate(propertiesProvider);
            ref.invalidate(currentMonthChargesProvider);
            return ref.refresh(dashboardProvider.future);
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppTheme.edgeSpace,
              12,
              AppTheme.edgeSpace,
              24,
            ),
            children: [
              const _TopRow(),
              const SizedBox(height: 20),
              summary.when(
                loading: () => const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: CircularProgressIndicator()),
                ),
                error: (e, _) => ErrorView(
                  error: e,
                  onRetry: () => ref.invalidate(dashboardProvider),
                ),
                // Nothing added yet: only the setup steps, not a page of zeros.
                data: (s) => settingUp && s.properties == 0
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            name == null || name.isEmpty
                                ? l10n.dashboardWelcomeNoName
                                : l10n.dashboardWelcome(name),
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 16),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(
                              AppTheme.radius,
                            ),
                            child: const SizedBox(
                              height: 180,
                              child: ScenePicture(Scene.houses),
                            ),
                          ),
                          const SizedBox(height: 12),
                          const OnboardingCard(),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CollectedHeader(
                            label: l10n.dashboardCollected,
                            collected: s.collectedThisMonth,
                            due: s.dueThisMonth,
                            locale: locale,
                          ),
                          const SizedBox(height: 16),
                          FilledButton(
                            key: const Key('recordPayment'),
                            onPressed: () => recordPayment(context),
                            child: Text(l10n.logPayment),
                          ),
                          if (!caretaker) ...[
                            const SizedBox(height: 8),
                            const OnboardingCard(),
                            if (s.unregisteredLeases > 0)
                              Card(
                                child: ListTile(
                                  key: const Key('unregisteredLeases'),
                                  leading: const IconBadge(
                                    Icons.how_to_reg_outlined,
                                    tone: Tone.notice,
                                  ),
                                  title: Text(
                                    l10n.unregisteredBanner(
                                      s.unregisteredLeases,
                                    ),
                                  ),
                                  subtitle: Text(l10n.unregisteredBannerHelp),
                                  trailing: const Icon(Icons.chevron_right),
                                  onTap: () =>
                                      context.push('/leases/unregistered'),
                                ),
                              ),
                          ],
                          _StillOwing(outstanding: s.outstanding),
                          const _Buildings(),
                          const SizedBox(height: 22),
                          Text(
                            l10n.keepAnEyeOn,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          _WatchList(summary: s),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The search pill, which opens the tenants list, and settings.
class _TopRow extends StatelessWidget {
  const _TopRow();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        Expanded(
          child: Material(
            color: Colors.white,
            elevation: 3,
            shadowColor: const Color(0x4017171F),
            shape: const StadiumBorder(side: BorderSide(color: AppTheme.line)),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              key: const Key('homeSearch'),
              onTap: () => context.push('/tenants'),
              child: Container(
                constraints: const BoxConstraints(minHeight: 50),
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    const Icon(Icons.search, size: 22),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.findTenant,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyLarge
                            ?.copyWith(color: AppTheme.slate),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          key: const Key('settingsButton'),
          tooltip: l10n.navSettings,
          onPressed: () => context.push('/settings'),
          icon: const Icon(Icons.settings_outlined, color: AppTheme.ink),
        ),
      ],
    );
  }
}

/// A row of cards that share the width, or scroll sideways when they don't fit.
class _CardStrip extends StatelessWidget {
  const _CardStrip({
    required this.across,
    required this.minWidth,
    required this.gap,
    required this.children,
  });

  final int across;
  final double minWidth;
  final double gap;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final width = max(
        (box.maxWidth - gap * (across - 1)) / across,
        MediaQuery.textScalerOf(context).scale(minWidth),
      );
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (i, child) in children.indexed) ...[
              if (i > 0) SizedBox(width: gap),
              SizedBox(width: width, child: child),
            ],
          ],
        ),
      );
    },
  );
}

class _StillOwing extends ConsumerWidget {
  const _StillOwing({required this.outstanding});

  final int outstanding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = ref.watch(localeControllerProvider).languageCode;
    final late = ref.watch(arrearsListProvider).value ?? const [];
    if (late.isEmpty) return const SizedBox.shrink();
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(top: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () => context.push('/arrears'),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              children: [
                Text(l10n.stillOwing, style: text.titleMedium),
                Text(
                  formatBirr(outstanding, locale: locale),
                  style: text.bodyMedium?.copyWith(color: AppTheme.slate),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _CardStrip(
            across: 3,
            minWidth: 106,
            gap: 8,
            children: [for (final a in late.take(9)) _card(context, a, locale)],
          ),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, Arrears a, String locale) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final name = a.tenantName ?? a.unitLabel ?? '';
    final first = name.split(' ').first;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InitialsAvatar(name, size: 36),
            const SizedBox(height: 8),
            Text(
              first,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: text.titleSmall,
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                formatBirr(a.owed, locale: locale),
                style: text.bodyMedium?.copyWith(color: AppTheme.owing),
              ),
            ),
            const SizedBox(height: 8),
            // The reminder is written and confirmed on the tenant's own page.
            TextButton(
              key: Key('remind-${a.leaseId}'),
              onPressed: () => context.push('/arrears/${a.leaseId}'),
              style: TextButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
                padding: const EdgeInsets.symmetric(horizontal: 4),
                backgroundColor: AppTheme.fog,
                foregroundColor: AppTheme.ink,
                textStyle: text.titleSmall?.copyWith(fontSize: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: FittedBox(
                child: Text(
                  l10n.remind,
                  semanticsLabel: l10n.remindTenant(first),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Buildings extends ConsumerWidget {
  const _Buildings();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final properties = ref.watch(propertiesProvider).value ?? const [];
    if (properties.isEmpty) return const SizedBox.shrink();
    final charges = ref.watch(currentMonthChargesProvider).value ?? const [];

    return Padding(
      padding: const EdgeInsets.only(top: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.yourBuildings,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          _CardStrip(
            across: 2,
            minWidth: 140,
            gap: 12,
            children: [
              for (final p in properties)
                _card(
                  context,
                  ref,
                  p,
                  charges,
                  properties.where((o) => o.name == p.name).length,
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _card(
    BuildContext context,
    WidgetRef ref,
    Property p,
    List<Charge> charges,
    int sameName,
  ) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    // Charges only carry the property's name, so skip the count when two share one.
    final byLease = <int, bool>{};
    if (sameName == 1) {
      for (final c in charges.where((c) => c.propertyName == p.name)) {
        byLease[c.leaseId] =
            (byLease[c.leaseId] ?? true) && c.status == ChargeStatus.paid;
      }
    }
    final paid = byLease.values.where((v) => v).length;
    return InkWell(
      key: Key('building-${p.id}'),
      borderRadius: BorderRadius.circular(AppTheme.radius),
      onTap: () {
        ref.read(selectedPropertyProvider.notifier).set(p.id);
        context.go('/properties');
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppTheme.radius),
            child: SizedBox(
              height: 136,
              child: ScenePicture(Scene.forUnits(p.unitsCount)),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            p.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.titleSmall,
          ),
          Text(
            byLease.isEmpty
                ? l10n.unitsCount(p.unitsCount)
                : l10n.paidOfUnits(paid, byLease.length),
            style: text.bodySmall?.copyWith(color: AppTheme.slate),
          ),
        ],
      ),
    );
  }
}

/// Everything else worth a look, each opening its own page.
class _WatchList extends ConsumerWidget {
  const _WatchList({required this.summary});

  final DashboardSummary summary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = ref.watch(localeControllerProvider).languageCode;
    final caretaker = ref.watch(isCaretakerProvider);
    final s = summary;
    String birr(int v) => formatBirr(v, locale: locale);

    Widget row(
      String label,
      IconData icon,
      String value, {
      String? key,
      Tone tone = Tone.neutral,
      required VoidCallback onTap,
    }) => ListTile(
      key: key == null ? null : Key(key),
      leading: IconBadge(icon, tone: tone),
      title: Text(label),
      trailing: Text(
        value,
        style: Theme.of(context).textTheme.titleSmall
            ?.copyWith(color: tone == Tone.bad ? AppTheme.owing : null),
      ),
      onTap: onTap,
    );
    Tone when(bool on, Tone tone) => on ? tone : Tone.neutral;

    return RowsCard(
      children: [
        row(
          l10n.dashboardOutstanding,
          Icons.account_balance_wallet_outlined,
          birr(s.outstanding),
          tone: when(s.outstanding > 0, Tone.bad),
          onTap: () {
            ref.read(rentFilterProvider.notifier).set('unpaid');
            context.go('/rent');
          },
        ),
        row(
          l10n.dashboardLateTenants,
          Icons.schedule,
          '${s.lateTenants}',
          key: 'lateTenantsTile',
          tone: when(s.lateTenants > 0, Tone.bad),
          onTap: () => context.push('/arrears'),
        ),
        row(
          l10n.dashboardOpenRepairs,
          Icons.handyman_outlined,
          '${s.openRepairs}',
          onTap: () => context.go('/repairs'),
        ),
        row(
          l10n.dashboardLeasesEnding,
          Icons.event_outlined,
          '${s.leasesEndingSoon}',
          key: 'leasesEndingTile',
          tone: when(s.leasesEndingSoon > 0, Tone.notice),
          onTap: () => context.push('/leases/ending'),
        ),
        row(
          l10n.dashboardServicesDue,
          Icons.electrical_services,
          '${s.servicesDue}',
          key: 'servicesDueTile',
          tone: when(s.servicesDue > 0, Tone.notice),
          onTap: () => context.push('/equipment/due'),
        ),
        if (!caretaker)
          row(
            l10n.dashboardExpenses,
            Icons.receipt_long_outlined,
            birr(s.expensesThisMonth),
            key: 'expensesTile',
            onTap: () => context.push('/expenses'),
          ),
        row(
          l10n.dashboardVacant,
          Icons.key_outlined,
          '${s.vacantUnits}',
          onTap: () => context.go('/properties'),
        ),
        if (s.vacancyLostThisYear != null)
          row(
            l10n.dashboardVacancyLost,
            Icons.trending_down,
            birr(s.vacancyLostThisYear!),
            key: 'vacancyLostTile',
            tone: when(s.vacancyLostThisYear! > 0, Tone.notice),
            onTap: () => context.push('/vacancy'),
          ),
        ListTile(
          key: const Key('tenantsTile'),
          leading: const IconBadge(Icons.people_outline, tone: Tone.neutral),
          title: Text(l10n.navTenants),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push('/tenants'),
        ),
      ],
    );
  }
}
