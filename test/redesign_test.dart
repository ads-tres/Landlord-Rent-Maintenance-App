import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:landlord_app/core/storage/secure_store.dart';
import 'package:landlord_app/core/theme.dart';
import 'package:landlord_app/features/auth/application/auth_controller.dart';
import 'package:landlord_app/features/home/home_shell.dart';
import 'package:landlord_app/features/leases/data/leases_repository.dart';
import 'package:landlord_app/features/leases/domain/charge.dart';
import 'package:landlord_app/features/leases/domain/lease.dart';
import 'package:landlord_app/features/leases/presentation/lease_detail_screen.dart';
import 'package:landlord_app/features/payments/data/payments_repository.dart';
import 'package:landlord_app/features/payments/presentation/log_payment_screen.dart';
import 'package:landlord_app/features/properties/data/properties_repository.dart';
import 'package:landlord_app/features/properties/domain/property.dart';
import 'package:landlord_app/features/properties/domain/unit.dart';
import 'package:landlord_app/features/properties/presentation/properties_screen.dart';
import 'package:landlord_app/features/properties/presentation/property_detail_screen.dart';
import 'package:landlord_app/features/rent/presentation/rent_screen.dart';
import 'package:landlord_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _Leases extends Mock implements LeasesRepository {}

class _Payments extends Mock implements PaymentsRepository {}

class _Properties extends Mock implements PropertiesRepository {}

Unit unit(int id, {String? tenant}) => Unit(
  id: id,
  propertyId: 1,
  label: 'Room $id',
  status: tenant == null ? UnitStatus.vacant : UnitStatus.occupied,
  activeLease: tenant == null
      ? null
      : ActiveLeaseSummary(
          id: 100 + id,
          monthlyRent: 1000000,
          endDate: DateTime(2028),
          tenantName: tenant,
        ),
);

Charge charge(int unitId, String status) => Charge(
  id: unitId,
  leaseId: 100 + unitId,
  period: '2026-11',
  amountDue: 1000000,
  amountPaid: status == 'paid' ? 1000000 : 0,
  balance: status == 'paid' ? 0 : 1000000,
  dueDate: DateTime(2026, 11, 5),
  status: ChargeStatus.parse(status),
  daysLate: status == 'late' ? 3 : 0,
  tenantName: 'Tenant $unitId',
  unitLabel: 'Room $unitId',
  propertyName: 'Bole House',
);

Lease lease(int id, String tenant, String unit) => Lease(
  id: id,
  unitId: id,
  tenantId: id,
  startDate: DateTime(2026),
  endDate: DateTime(2028),
  monthlyRent: 1000000,
  deposit: 0,
  dueDay: 5,
  status: LeaseStatus.active,
  tenantName: tenant,
  unitLabel: unit,
);

/// Opens [screen] at `/`; every other page only shows its address.
Widget app(Widget screen, List<Override> overrides, {String code = 'en'}) =>
    ProviderScope(
      overrides: [
        keyValueStoreProvider.overrideWithValue(
          MemoryKeyValueStore({'locale': code}),
        ),
        ...overrides,
      ],
      child: MaterialApp.router(
        theme: AppTheme.light(),
        locale: Locale(code),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        routerConfig: GoRouter(
          routes: [
            GoRoute(path: '/', builder: (_, _) => screen),
            GoRoute(
              path: '/:rest(.*)',
              builder: (_, state) => Scaffold(body: Text('at ${state.uri}')),
            ),
          ],
        ),
      ),
    );

void main() {
  setUpAll(() async {
    // Real widths: the test font is much wider than the ones the app ships.
    for (final (family, weights) in const [
      ('Figtree', [400, 500, 600, 700]),
      ('NotoSansEthiopic', [400, 600, 700]),
    ]) {
      final loader = FontLoader(family);
      for (final w in weights) {
        loader.addFont(rootBundle.load('assets/fonts/$family-$w.ttf'));
      }
      await loader.load();
    }
  });

  test('a unit is judged on all of its charges this month', () {
    final u = unit(1, tenant: 'Almaz');
    expect(UnitRent.of(u, null), UnitRent.unknown);
    expect(UnitRent.of(u, []), UnitRent.unknown);
    expect(UnitRent.of(u, [charge(1, 'paid')]), UnitRent.paid);
    expect(
      UnitRent.of(u, [charge(1, 'paid'), charge(1, 'late')]),
      UnitRent.owing,
    );
    expect(UnitRent.of(u, [charge(1, 'partial')]), UnitRent.owing);
    // Not due yet is not owing.
    expect(UnitRent.of(u, [charge(1, 'due')]), UnitRent.due);
    expect(UnitRent.of(unit(2), []), UnitRent.vacant);
  });

  group('units tab', () {
    late _Properties properties;
    late _Leases leases;

    setUp(() {
      properties = _Properties();
      leases = _Leases();
      when(properties.list).thenAnswer(
        (_) async => const [
          Property(id: 1, name: 'Bole House', unitsCount: 4),
          Property(id: 2, name: 'Garden Row', unitsCount: 1),
        ],
      );
      when(() => properties.get(1)).thenAnswer(
        (_) async => Property(
          id: 1,
          name: 'Bole House',
          units: [
            unit(1, tenant: 'Almaz Tesfaye'),
            unit(2, tenant: 'Dawit Tesfaye'),
            unit(3),
          ],
        ),
      );
      when(() => properties.get(2)).thenAnswer(
        (_) async => Property(
          id: 2,
          name: 'Garden Row',
          units: [unit(9, tenant: 'Yonas Alemu')],
        ),
      );
      when(() => leases.charges(period: any(named: 'period')))
          .thenAnswer((_) async => [charge(1, 'paid'), charge(2, 'late')]);
    });

    Widget screen({bool caretaker = false}) => app(const PropertiesScreen(), [
      propertiesRepositoryProvider.overrideWithValue(properties),
      leasesRepositoryProvider.overrideWithValue(leases),
      isCaretakerProvider.overrideWithValue(caretaker),
    ]);

    testWidgets('shows who has paid and opens the lease of a unit', (
      tester,
    ) async {
      await tester.pumpWidget(screen());
      await tester.pumpAndSettle();
      expect(find.text('1 of 2 have paid'), findsOneWidget);
      expect(find.text('1 vacant'), findsOneWidget);
      expect(find.byKey(const Key('viewLease')), findsNothing);

      await tester.tap(find.byKey(const Key('unit-2')));
      await tester.pumpAndSettle();
      expect(find.text('Dawit Tesfaye'), findsOneWidget);
      expect(find.text('Outstanding Br 10,000 · 3 days late'), findsOneWidget);
      expect(find.byKey(const Key('unitHistory-2')), findsOneWidget);

      await tester.tap(find.byKey(const Key('viewLease')));
      await tester.pumpAndSettle();
      expect(find.text('at /leases/102'), findsOneWidget);
    });

    testWidgets('switches between properties', (tester) async {
      await tester.pumpWidget(screen());
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('unit-1')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('property-2')));
      await tester.pumpAndSettle();
      expect(find.text('Room 9'), findsOneWidget);
      expect(find.byKey(const Key('viewLease')), findsNothing);
      // Nothing billed there: no claim about who paid.
      expect(find.text('1 unit'), findsOneWidget);
    });

    testWidgets('still lists the units when the charges fail to load', (
      tester,
    ) async {
      when(() => leases.charges(period: any(named: 'period')))
          .thenAnswer((_) async => throw Exception('offline'));
      await tester.pumpWidget(screen());
      await tester.pumpAndSettle();
      expect(find.text('3 units'), findsOneWidget);
      expect(find.text('Room 1'), findsOneWidget);
    });

    testWidgets('caretakers cannot add units or let a vacant one', (
      tester,
    ) async {
      await tester.pumpWidget(screen(caretaker: true));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('addUnitTile')), findsNothing);
      expect(find.byKey(const Key('addPropertyFab')), findsNothing);
      await tester.tap(find.byKey(const Key('unit-3')));
      await tester.pumpAndSettle();
      expect(find.text('Unit history'), findsNothing);
    });
  });

  for (final code in ['en', 'am']) {
    testWidgets('units, payments and lease fit large text on a small phone '
        '($code)', (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);

      final leases = _Leases();
      final properties = _Properties();
      final payments = _Payments();
      final home = Property(
        id: 1,
        name: 'Bole House',
        unitsCount: 2,
        units: [
          unit(1, tenant: 'Almaz Tesfaye'),
          unit(2),
        ],
      );
      when(properties.list).thenAnswer((_) async => [home]);
      when(() => properties.get(1)).thenAnswer((_) async => home);
      when(() => leases.charges(period: any(named: 'period')))
          .thenAnswer((_) async => [charge(1, 'late')]);
      when(() => leases.charges(leaseId: any(named: 'leaseId')))
          .thenAnswer((_) async => [charge(1, 'late')]);
      when(() => leases.get(1))
          .thenAnswer((_) async => lease(1, 'Almaz Tesfaye', 'Room 1'));
      when(() => payments.forLease(1)).thenAnswer((_) async => []);

      for (final screen in const [
        PropertiesScreen(),
        RentScreen(),
        LeaseDetailScreen(leaseId: 1),
        LogPaymentScreen(leaseId: 1),
      ]) {
        await tester.pumpWidget(
          app(screen, [
            leasesRepositoryProvider.overrideWithValue(leases),
            propertiesRepositoryProvider.overrideWithValue(properties),
            paymentsRepositoryProvider.overrideWithValue(payments),
          ], code: code),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$screen');
        await tester.pumpWidget(const SizedBox());
      }
    });
  }

  testWidgets('recording a payment asks who paid first', (tester) async {
    final leases = _Leases();
    when(() => leases.charges(period: any(named: 'period')))
        .thenAnswer((_) async => []);
    when(leases.active).thenAnswer(
      (_) async => [
        lease(1, 'Almaz Tesfaye', 'Room 1'),
        lease(2, 'Dawit Bekele', 'Room 2'),
      ],
    );
    await tester.pumpWidget(
      app(const RentScreen(), [
        leasesRepositoryProvider.overrideWithValue(leases),
      ]),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('recordPaymentAction')));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('whoPaidSearch')), 'room 2');
    await tester.pumpAndSettle();
    expect(find.text('Almaz Tesfaye'), findsNothing);
    await tester.tap(find.byKey(const Key('payFor-2')));
    await tester.pumpAndSettle();
    expect(find.text('at /payments/new?leaseId=2'), findsOneWidget);
  });

  for (final caretaker in [false, true]) {
    testWidgets(
      '${caretaker ? 'caretakers have no' : 'landlords have a'} Reports tab',
      (tester) async {
        final router = GoRouter(
          routes: [
            StatefulShellRoute.indexedStack(
              builder: (_, _, shell) => HomeShell(shell: shell),
              branches: [
                for (final path in ['/', '/units', '/rent', '/fix', '/reports'])
                  StatefulShellBranch(
                    routes: [
                      GoRoute(path: path, builder: (_, _) => const SizedBox()),
                    ],
                  ),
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
              isCaretakerProvider.overrideWithValue(caretaker),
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
        expect(find.text('Units'), findsOneWidget);
        expect(find.text('Reports'), caretaker ? findsNothing : findsOneWidget);
        // Even if a link leads there.
        router.go('/reports');
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      },
    );
  }
}
