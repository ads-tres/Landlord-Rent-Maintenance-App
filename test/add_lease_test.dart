import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_app/core/storage/secure_store.dart';
import 'package:landlord_app/features/leases/data/leases_repository.dart';
import 'package:landlord_app/features/leases/domain/lease.dart';
import 'package:landlord_app/features/leases/presentation/add_lease_screen.dart';
import 'package:landlord_app/features/tenants/data/tenants_repository.dart';
import 'package:landlord_app/features/tenants/domain/tenant.dart';
import 'package:landlord_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

import 'leases_test.dart' show leaseJson;

class MockLeases extends Mock implements LeasesRepository {}

class MockTenants extends Mock implements TenantsRepository {}

const _paid = Key('paidThroughField');

void main() {
  setUpAll(() => registerFallbackValue(DateTime(2026)));

  late MockLeases leases;
  late MockTenants tenants;

  Future<void> open(WidgetTester tester, {DateTime? start}) async {
    tester.view.physicalSize = const Size(500, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          keyValueStoreProvider.overrideWithValue(
            MemoryKeyValueStore({'locale': 'en'}),
          ),
          leasesRepositoryProvider.overrideWithValue(leases),
          tenantsRepositoryProvider.overrideWithValue(tenants),
        ],
        child: MaterialApp(
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: AddLeaseScreen(unitId: 3, unitLabel: 'Room 3', start: start),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  setUp(() {
    leases = MockLeases();
    tenants = MockTenants();
    when(leases.rules).thenThrow(Exception('offline'));
    when(() => tenants.list(query: any(named: 'query'))).thenAnswer(
      (_) async => [
        Tenant.fromJson({
          'id': 4,
          'full_name': 'Almaz Tesfaye',
          'phone': '+251911234567',
        }),
      ],
    );
  });

  Future<void> save(WidgetTester tester) async {
    await tester.tap(find.byKey(const Key('saveLeaseButton')));
    await tester.pumpAndSettle();
  }

  testWidgets('a lease that starts now does not ask about earlier rent', (
    tester,
  ) async {
    await open(tester);
    expect(find.byKey(_paid), findsNothing);
  });

  testWidgets('a lease that began earlier must say what is already paid', (
    tester,
  ) async {
    when(
      () => leases.create(
        unitId: any(named: 'unitId'),
        tenantId: any(named: 'tenantId'),
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        monthlyRent: any(named: 'monthlyRent'),
        deposit: any(named: 'deposit'),
        dueDay: any(named: 'dueDay'),
        conditionNotes: any(named: 'conditionNotes'),
        paidThrough: any(named: 'paidThrough'),
      ),
    ).thenAnswer((_) async => Lease.fromJson(leaseJson));

    final now = DateTime.now();
    await open(tester, start: DateTime(now.year, now.month - 2, 5));

    await tester.tap(find.byKey(const Key('tenantDropdown')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Almaz Tesfaye').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('rentField')), '8000');
    await tester.enterText(find.byKey(const Key('conditionField')), 'Good');

    await save(tester);
    verifyNever(
      () => leases.create(
        unitId: any(named: 'unitId'),
        tenantId: any(named: 'tenantId'),
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        monthlyRent: any(named: 'monthlyRent'),
        deposit: any(named: 'deposit'),
        dueDay: any(named: 'dueDay'),
        conditionNotes: any(named: 'conditionNotes'),
        paidThrough: any(named: 'paidThrough'),
      ),
    );

    // Three months to choose from, newest first, then "nothing paid".
    await tester.tap(find.byKey(_paid));
    await tester.pumpAndSettle();
    expect(find.byType(DropdownMenuItem<String>), findsNWidgets(4));
    await tester.tap(find.byType(DropdownMenuItem<String>).first);
    await tester.pumpAndSettle();
    await save(tester);

    final sent = verify(
      () => leases.create(
        unitId: 3,
        tenantId: 4,
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        monthlyRent: 800000,
        deposit: 0,
        dueDay: 5,
        conditionNotes: 'Good',
        paidThrough: captureAny(named: 'paidThrough'),
      ),
    ).captured.single;
    expect(sent, '${now.year}-${now.month.toString().padLeft(2, '0')}');
  });

  testWidgets('a tenant of many years gets an end date still to come', (
    tester,
  ) async {
    final now = DateTime.now();
    await open(tester, start: DateTime(now.year - 3, now.month, 1));
    expect(
      find.textContaining('The first 2 years have passed'),
      findsOneWidget,
    );
  });

  testWidgets('a new lease gets the shortest term', (tester) async {
    await open(tester);
    expect(find.textContaining('at least 2 years'), findsOneWidget);
  });

  testWidgets('with no tenants the form offers to add one', (tester) async {
    when(() => tenants.list(query: any(named: 'query')))
        .thenAnswer((_) async => []);
    await open(tester);

    expect(find.byKey(const Key('firstTenantButton')), findsOneWidget);
    await tester.enterText(find.byKey(const Key('rentField')), '8000');
    await tester.enterText(find.byKey(const Key('conditionField')), 'Good');
    await save(tester);
    expect(find.text('No tenants yet. Add the tenant first.'), findsWidgets);
  });
}
