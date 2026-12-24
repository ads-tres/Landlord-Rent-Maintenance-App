import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_app/features/properties/data/properties_repository.dart';
import 'package:landlord_app/features/properties/domain/unit.dart';
import 'package:landlord_app/features/properties/presentation/property_detail_screen.dart';
import 'package:landlord_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class MockProperties extends Mock implements PropertiesRepository {}

void main() {
  test('suggests the next room name', () {
    expect(nextUnitLabel('Room 1'), 'Room 2');
    expect(nextUnitLabel('ክፍል 9'), 'ክፍል 10');
    expect(nextUnitLabel('A09'), 'A10');
    expect(nextUnitLabel('2B'), '');
    expect(nextUnitLabel('Shop'), '');
  });

  testWidgets('adds several rooms without closing the form', (tester) async {
    final repo = MockProperties();
    when(
      () => repo.addUnit(
        1,
        label: any(named: 'label'),
        bedrooms: any(named: 'bedrooms'),
      ),
    ).thenAnswer((_) async => Unit(id: 10, propertyId: 1, label: 'Room 1'));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [propertiesRepositoryProvider.overrideWithValue(repo)],
        child: MaterialApp(
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: Scaffold(
            body: Consumer(
              builder: (context, ref, _) => TextButton(
                onPressed: () => addUnit(context, ref, 1),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Room 1');
    await tester.tap(find.byKey(const Key('saveAndAddAnother')));
    await tester.pumpAndSettle();
    expect(find.text('Room 1 added.'), findsOneWidget);
    expect(find.text('Room 2'), findsOneWidget);

    // Finishing does not add the suggested room.
    await tester.tap(find.byKey(const Key('doneAdding')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('doneAdding')), findsNothing);
    verify(() => repo.addUnit(1, label: 'Room 1')).called(1);
    verifyNever(() => repo.addUnit(1, label: 'Room 2'));
  });
}
