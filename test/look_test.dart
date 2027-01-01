import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_app/core/storage/secure_store.dart';
import 'package:landlord_app/core/theme.dart';
import 'package:landlord_app/features/auth/application/auth_controller.dart';
import 'package:landlord_app/features/auth/presentation/phone_screen.dart';
import 'package:landlord_app/features/home/dashboard_screen.dart';
import 'package:landlord_app/features/leases/data/leases_repository.dart';
import 'package:landlord_app/features/leases/domain/charge.dart';
import 'package:landlord_app/features/payments/data/payments_repository.dart';
import 'package:landlord_app/features/payments/domain/dashboard_summary.dart';
import 'package:landlord_app/features/rent/presentation/rent_screen.dart';
import 'package:landlord_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _Leases extends Mock implements LeasesRepository {}

/// The main screens on a small phone with large text, in both languages, with the app's
/// real fonts. A row that doesn't fit fails the test.
void main() {
  setUpAll(() async {
    for (final (family, ext) in [
      ('Figtree', 'ttf'),
      ('NotoSansEthiopic', 'ttf'),
    ]) {
      final loader = FontLoader(family);
      for (final w in [400, 600, 700]) {
        loader.addFont(rootBundle.load('assets/fonts/$family-$w.$ext'));
      }
      await loader.load();
    }
  });

  const summary = DashboardSummary(
    collectedThisMonth: 123456789,
    dueThisMonth: 234567890,
    outstanding: 111111101,
    lateTenants: 12,
    openRepairs: 3,
    leasesEndingSoon: 4,
    properties: 3,
    units: 20,
    vacantUnits: 2,
    vacancyLostThisYear: 4666667,
    unregisteredLeases: 5,
  );
  Charge charge(int id, String status) => Charge.fromJson({
    'id': id,
    'lease_id': id,
    'period': '2026-11',
    'type': 'rent',
    'amount_due': 123456789,
    'amount_paid': status == 'paid' ? 123456789 : 0,
    'balance': status == 'paid' ? 0 : 123456789,
    'due_date': '2026-11-05',
    'status': status,
    'days_late': 23,
    'tenant_name': 'ሰላማዊት ገብረማርያም ወልደሚካኤል',
    'unit_label': 'ክፍል 3',
    'property_name': 'የቦሌ ግቢ',
  });

  for (final language in ['am', 'en']) {
    for (final (name, screen) in [
      ('login', const PhoneScreen()),
      ('home', const DashboardScreen()),
      ('rent', const RentScreen()),
    ]) {
      testWidgets('$name fits a small phone with large text ($language)', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(320, 2400);
        tester.view.devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = 1.5;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearAllTestValues);

        final leases = _Leases();
        when(() => leases.charges(period: any(named: 'period'))).thenAnswer(
          (_) async => [charge(1, 'late'), charge(2, 'paid'), charge(3, 'due')],
        );

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              keyValueStoreProvider.overrideWithValue(
                MemoryKeyValueStore({'locale': language}),
              ),
              isCaretakerProvider.overrideWithValue(true),
              dashboardProvider.overrideWith((ref) async => summary),
              leasesRepositoryProvider.overrideWithValue(leases),
            ],
            child: MaterialApp(
              theme: AppTheme.light(),
              locale: Locale(language),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              home: screen,
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
