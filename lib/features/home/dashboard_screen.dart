import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/locale_controller.dart';
import '../../core/utils/money.dart';
import '../../core/widgets/async_views.dart';
import '../../core/widgets/brand.dart';
import '../../core/widgets/surfaces.dart';
import '../../l10n/app_localizations.dart';
import '../auth/application/auth_controller.dart';
import '../payments/data/payments_repository.dart';
import '../rent/presentation/rent_screen.dart';
import '../onboarding/data/onboarding_repository.dart';
import '../onboarding/presentation/onboarding_screen.dart';

/// Home screen: this month's money, late tenants, repairs and leases ending soon.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = ref.watch(localeControllerProvider).languageCode;
    final caretaker = ref.watch(isCaretakerProvider);
    final user = ref.watch(authControllerProvider).value;
    final summary = ref.watch(dashboardProvider);
    final name = user?.name;
    final settingUp =
        !caretaker &&
        (ref.watch(onboardingProvider).value?.showOnHome ?? false);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const BrandMark(),
            const SizedBox(width: 10),
            Flexible(
              child: Text(l10n.appName, overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
        actions: [
          IconButton(
            key: const Key('settingsButton'),
            tooltip: l10n.navSettings,
            onPressed: () => context.push('/settings'),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () {
          ref.invalidate(onboardingProvider);
          return ref.refresh(dashboardProvider.future);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              name == null || name.isEmpty
                  ? l10n.dashboardWelcomeNoName
                  : l10n.dashboardWelcome(name),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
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
                  ? const OnboardingCard()
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        HeroCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l10n.dashboardCollected),
                              const SizedBox(height: 4),
                              FittedBox(
                                child: Text(
                                  formatBirr(
                                    s.collectedThisMonth,
                                    locale: locale,
                                  ),
                                  style: const TextStyle(
                                    fontSize: 36,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                l10n.dashboardDueThisMonth(
                                  formatBirr(s.dueThisMonth, locale: locale),
                                ),
                                style: const TextStyle(
                                  color: Color(0xFFC4DDD2),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (!caretaker) const OnboardingCard(),
                        if (!caretaker && s.unregisteredLeases > 0)
                          Card(
                            child: ListTile(
                              key: const Key('unregisteredLeases'),
                              leading: const IconBadge(
                                Icons.how_to_reg_outlined,
                                tone: Tone.notice,
                              ),
                              title: Text(
                                l10n.unregisteredBanner(s.unregisteredLeases),
                              ),
                              subtitle: Text(l10n.unregisteredBannerHelp),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => context.push('/leases/unregistered'),
                            ),
                          ),
                        if (!caretaker)
                          Card(
                            child: ListTile(
                              key: const Key('openReport'),
                              leading: const IconBadge(
                                Icons.assessment_outlined,
                              ),
                              title: Text(l10n.reportOpen),
                              subtitle: Text(l10n.reportOpenHelp),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => context.push('/reports/quarterly'),
                            ),
                          ),
                        const SizedBox(height: 5),
                        GridView(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                                // Room for two lines of label at any text size.
                                mainAxisExtent:
                                    72 +
                                    MediaQuery.textScalerOf(context).scale(36),
                              ),
                          children: [
                            _Tile(
                              label: l10n.dashboardOutstanding,
                              icon: Icons.account_balance_wallet_outlined,
                              value: formatBirr(s.outstanding, locale: locale),
                              tone: s.outstanding > 0 ? Tone.bad : Tone.neutral,
                              onTap: () => _openRent(context, ref, 'unpaid'),
                            ),
                            _Tile(
                              key: const Key('lateTenantsTile'),
                              label: l10n.dashboardLateTenants,
                              icon: Icons.schedule,
                              value: '${s.lateTenants}',
                              tone: s.lateTenants > 0 ? Tone.bad : Tone.neutral,
                              onTap: () => context.push('/arrears'),
                            ),
                            _Tile(
                              label: l10n.dashboardOpenRepairs,
                              icon: Icons.handyman_outlined,
                              value: '${s.openRepairs}',
                              onTap: () => context.go('/repairs'),
                            ),
                            _Tile(
                              key: const Key('leasesEndingTile'),
                              label: l10n.dashboardLeasesEnding,
                              icon: Icons.event_outlined,
                              value: '${s.leasesEndingSoon}',
                              tone: s.leasesEndingSoon > 0
                                  ? Tone.notice
                                  : Tone.neutral,
                              onTap: () => context.push('/leases/ending'),
                            ),
                            _Tile(
                              key: const Key('servicesDueTile'),
                              label: l10n.dashboardServicesDue,
                              icon: Icons.electrical_services,
                              value: '${s.servicesDue}',
                              tone: s.servicesDue > 0
                                  ? Tone.notice
                                  : Tone.neutral,
                              onTap: () => context.push('/equipment/due'),
                            ),
                            if (!caretaker)
                              _Tile(
                                key: const Key('expensesTile'),
                                label: l10n.dashboardExpenses,
                                icon: Icons.payments_outlined,
                                value: formatBirr(
                                  s.expensesThisMonth,
                                  locale: locale,
                                ),
                                onTap: () => context.push('/expenses'),
                              ),
                            _Tile(
                              label: l10n.dashboardUnits,
                              icon: Icons.meeting_room_outlined,
                              value: '${s.units}',
                              onTap: () => context.go('/properties'),
                            ),
                            _Tile(
                              label: l10n.dashboardVacant,
                              icon: Icons.key_outlined,
                              value: '${s.vacantUnits}',
                              onTap: () => context.go('/properties'),
                            ),
                            if (s.vacancyLostThisYear != null)
                              _Tile(
                                key: const Key('vacancyLostTile'),
                                label: l10n.dashboardVacancyLost,
                                icon: Icons.trending_down,
                                value: formatBirr(
                                  s.vacancyLostThisYear!,
                                  locale: locale,
                                ),
                                tone: s.vacancyLostThisYear! > 0
                                    ? Tone.notice
                                    : Tone.neutral,
                                onTap: () => context.push('/vacancy'),
                              ),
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

  void _openRent(BuildContext context, WidgetRef ref, String filter) {
    ref.read(rentFilterProvider.notifier).set(filter);
    context.go('/rent');
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    super.key,
    required this.label,
    required this.icon,
    required this.value,
    this.tone = Tone.neutral,
    this.onTap,
  });

  final String label;
  final IconData icon;
  final String value;
  final Tone tone;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        value,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: tone == Tone.bad
                              ? theme.colorScheme.error
                              : null,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconBadge(icon, tone: tone),
                ],
              ),
              const Spacer(),
              Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 13,
                  height: 1.3,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
