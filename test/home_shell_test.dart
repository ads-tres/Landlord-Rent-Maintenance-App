import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:landlord_app/core/offline/response_cache.dart';
import 'package:landlord_app/core/storage/secure_store.dart';
import 'package:landlord_app/features/home/home_shell.dart';
import 'package:landlord_app/features/leases/data/leases_repository.dart';
import 'package:landlord_app/features/rent/presentation/rent_screen.dart';
import 'package:landlord_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class MockLeasesRepository extends Mock implements LeasesRepository {}

void main() {
  testWidgets('coming back to a tab loads it again', (tester) async {
    final leases = MockLeasesRepository();
    var loads = 0;
    when(() => leases.charges(period: any(named: 'period')))
        .thenAnswer((_) async {
          loads++;
          return [];
        });

    StatefulShellBranch branch(String path, Widget child) =>
        StatefulShellBranch(
          routes: [GoRoute(path: path, builder: (_, _) => child)],
        );
    final router = GoRouter(
      initialLocation: '/rent',
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (_, _, shell) => HomeShell(shell: shell),
          branches: [
            branch('/home', const SizedBox()),
            branch('/properties', const SizedBox()),
            branch('/rent', const RentScreen()),
            branch('/repairs', const SizedBox()),
            branch('/reports', const SizedBox()),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          keyValueStoreProvider.overrideWithValue(
            MemoryKeyValueStore({'locale': 'en'}),
          ),
          leasesRepositoryProvider.overrideWithValue(leases),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(loads, 1);

    await tester.tap(find.text('Repairs'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Payments').last);
    await tester.pumpAndSettle();
    expect(loads, 2);

    // The connection comes back: today's figures replace the saved copy.
    final container = ProviderScope.containerOf(
      tester.element(find.byType(HomeShell)),
    );
    container.read(offlineStatusProvider.notifier).set(true);
    await tester.pumpAndSettle();
    expect(loads, 2);
    container.read(offlineStatusProvider.notifier).set(false);
    await tester.pumpAndSettle();
    expect(loads, 3);
  });
}
