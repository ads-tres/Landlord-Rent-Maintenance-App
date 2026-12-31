import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/offline/outbox.dart';
import '../../core/offline/response_cache.dart';
import '../../l10n/app_localizations.dart';
import '../arrears/data/arrears_repository.dart';
import '../auth/application/auth_controller.dart';
import '../onboarding/data/onboarding_repository.dart';
import '../payments/application/pending_payments.dart';
import '../payments/data/payments_repository.dart';
import '../properties/data/properties_repository.dart';
import '../rent/presentation/rent_screen.dart';
import '../repairs/data/repairs_repository.dart';
import '../reports/data/reports_repository.dart';
import 'presentation/sync_screen.dart';

/// Bottom navigation for the signed-in landlord, with offline and unsent-entry banners.
/// Unsent payments, expenses and repairs are retried on start, when the app returns to the
/// foreground, when the connection comes back, and every minute while something is waiting.
class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  late final AppLifecycleListener _lifecycle;
  late final Timer _retry;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () {
        _sync();
        _refreshTab(widget.shell.currentIndex);
        // Picks up changes made outside the app, e.g. linking Telegram.
        ref.read(authControllerProvider.notifier).refreshUser();
      },
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _sync());
    _retry = Timer.periodic(const Duration(minutes: 1), (_) {
      if (_waiting) _sync();
    });
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _retry.cancel();
    super.dispose();
  }

  Future<void> _sync() => syncAll(ref);

  /// Something can still be sent by itself; what the server refused needs the landlord.
  bool get _waiting =>
      (ref.read(pendingPaymentsProvider).value ?? const []).any(
        (p) => p.lastError == null,
      ) ||
      (ref.read(outboxProvider).value ?? const []).any(
        (i) => i.lastError == null,
      );

  /// Tabs stay alive behind each other, so without this one would show old totals
  /// after a change in another tab, or by a caretaker or co-owner on their own phone.
  void _refreshTab(int index) {
    switch (index) {
      case 0:
        ref.invalidate(dashboardProvider);
        ref.invalidate(onboardingProvider);
        ref.invalidate(arrearsListProvider);
        ref.invalidate(propertiesProvider);
        ref.invalidate(currentMonthChargesProvider);
      case 1:
        ref.invalidate(propertiesProvider);
        ref.invalidate(propertyProvider);
        ref.invalidate(currentMonthChargesProvider);
      case 2:
        ref.invalidate(monthChargesProvider);
      case 3:
        ref.invalidate(repairsProvider);
      case 4:
        ref.invalidate(quarterlyReportProvider);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final shell = widget.shell;
    final caretaker = ref.watch(isCaretakerProvider);
    final offline = ref.watch(offlineStatusProvider);
    ref.listen(offlineStatusProvider, (was, now) {
      if (was == true && !now) {
        _sync();
        // Replace the saved copy on screen with today's.
        _refreshTab(widget.shell.currentIndex);
      }
    });
    final pending = pendingCount(ref);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Column(
        children: [
          if (offline)
            Material(
              key: const Key('offlineBanner'),
              color: scheme.surfaceContainerHighest,
              child: SafeArea(
                bottom: false,
                child: ListTile(
                  dense: true,
                  leading: const Icon(Icons.cloud_off),
                  title: Text(l10n.offlineBanner),
                ),
              ),
            ),
          if (pending > 0)
            Material(
              key: const Key('pendingBanner'),
              color: scheme.tertiaryContainer,
              child: SafeArea(
                bottom: false,
                top: !offline,
                child: ListTile(
                  dense: true,
                  onTap: () => context.push('/sync'),
                  leading: Icon(
                    Icons.cloud_upload_outlined,
                    color: scheme.onTertiaryContainer,
                  ),
                  title: Text(
                    l10n.pendingPaymentsBanner(pending),
                    style: TextStyle(color: scheme.onTertiaryContainer),
                  ),
                  trailing: TextButton(
                    onPressed: _sync,
                    child: Text(l10n.syncNow),
                  ),
                ),
              ),
            ),
          Expanded(
            child: MediaQuery.removePadding(
              context: context,
              removeTop: offline || pending > 0,
              child: shell,
            ),
          ),
        ],
      ),
      bottomNavigationBar: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: scheme.outlineVariant)),
        ),
        // Five names side by side: larger text would break them in the middle.
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.1,
          child: NavigationBar(
            selectedIndex: caretaker && shell.currentIndex > 3
                ? 0
                : shell.currentIndex,
            onDestinationSelected: (i) {
              _refreshTab(i);
              shell.goBranch(i, initialLocation: i == shell.currentIndex);
            },
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.home_outlined),
                selectedIcon: const Icon(Icons.home),
                label: l10n.navDashboard,
              ),
              NavigationDestination(
                icon: const Icon(Icons.apartment_outlined),
                selectedIcon: const Icon(Icons.apartment),
                label: l10n.navProperties,
              ),
              NavigationDestination(
                icon: const Icon(Icons.payments_outlined),
                selectedIcon: const Icon(Icons.payments),
                label: l10n.navRent,
              ),
              NavigationDestination(
                icon: const Icon(Icons.handyman_outlined),
                selectedIcon: const Icon(Icons.handyman),
                label: l10n.navRepairs,
              ),
              // Caretakers don't see the landlord's income.
              if (!caretaker)
                NavigationDestination(
                  icon: const Icon(Icons.bar_chart_outlined),
                  selectedIcon: const Icon(Icons.bar_chart),
                  label: l10n.navReports,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
