import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_app/core/storage/secure_store.dart';
import 'package:landlord_app/features/leases/data/leases_repository.dart';
import 'package:landlord_app/features/leases/domain/rent_rules.dart';
import 'package:landlord_app/features/leases/presentation/add_lease_screen.dart';
import 'package:landlord_app/features/tenants/data/tenants_repository.dart';
import 'package:landlord_app/l10n/app_localizations.dart';

RentRules rules(double? months) =>
    RentRules(capPercent: 11.5, minLeaseYears: 2, maxDepositMonths: months);

void main() {
  test('rules read the deposit limit and cash date, both off by default', () {
    const base = {'rent_cap_percent': 11.5, 'min_lease_years': 2};
    final off = RentRules.fromJson(base);
    expect(off.maxDeposit(1000000), isNull);
    expect(off.cashAllowedOn(DateTime(2030)), isTrue);

    final on = RentRules.fromJson({
      ...base,
      'max_deposit_months': 1.5,
      'no_cash_from': '2027-01-01',
    });
    expect(on.maxDeposit(1000000), 1500000);
    expect(on.cashAllowedOn(DateTime(2026, 12, 31)), isTrue);
    expect(on.cashAllowedOn(DateTime(2027)), isFalse);
  });

  for (final (months, refused) in [(2.0, true), (null, false)]) {
    testWidgets('lease form with a limit of $months months', (tester) async {
      tester.view.physicalSize = const Size(1080, 3200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            keyValueStoreProvider.overrideWithValue(
              MemoryKeyValueStore({'locale': 'en'}),
            ),
            rentRulesProvider.overrideWith((ref) async => rules(months)),
            tenantsProvider.overrideWith((ref) async => []),
          ],
          child: const MaterialApp(
            localizationsDelegates: [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: AddLeaseScreen(unitId: 3, unitLabel: 'Room 3'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final deposit = find.widgetWithText(TextFormField, 'Deposit (Br)');
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Monthly rent (Br)'),
        '10000',
      );
      await tester.enterText(deposit, '20001');
      tester.state<FormState>(find.byType(Form)).validate();
      await tester.pumpAndSettle();
      expect(
        find.text('The deposit can be at most Br 20,000.'),
        refused ? findsOneWidget : findsNothing,
      );
    });
  }
}
