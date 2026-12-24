import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_app/core/utils/app_dates.dart';
import 'package:landlord_app/core/utils/dates.dart';
import 'package:landlord_app/core/widgets/date_picker.dart';
import 'package:landlord_app/l10n/app_localizations.dart';

void main() {
  DateTime? picked;
  DateTimeRange? range;

  Future<void> open(
    WidgetTester tester, {
    bool ethiopian = true,
    String locale = 'en',
    DateTime? initial,
    DateTime? first,
    DateTime? last,
    bool asRange = false,
  }) async {
    picked = null;
    range = null;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatesProvider.overrideWithValue(
            AppDates(locale: locale, ethiopian: ethiopian),
          ),
        ],
        child: MaterialApp(
          locale: Locale(locale),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                if (asRange) {
                  range = await pickDateRange(
                    context: context,
                    firstDate: first ?? DateTime(2015),
                    lastDate: last ?? DateTime(2100),
                  );
                } else {
                  picked = await pickDate(
                    context: context,
                    initialDate: initial ?? DateTime(2026, 12, 24),
                    firstDate: first ?? DateTime(2015),
                    lastDate: last ?? DateTime(2100),
                  );
                }
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  String text(WidgetTester tester, String key) =>
      tester.widget<Text>(find.byKey(Key(key))).data!;

  Future<void> ok(WidgetTester tester) async {
    await tester.tap(find.byKey(const Key('datePickerOk')));
    await tester.pumpAndSettle();
  }

  testWidgets('picks an Ethiopian day and returns the Gregorian date', (
    tester,
  ) async {
    await open(tester, locale: 'am');
    expect(text(tester, 'ethiopianSelected'), '15 ታኅሣሥ 2019');

    // Genna, 29 Tahsas 2019, is 7 January 2027.
    await tester.tap(find.byKey(const Key('day-2019-4-29')));
    await tester.pump();
    expect(text(tester, 'ethiopianSelected'), '29 ታኅሣሥ 2019');
    await ok(tester);
    expect(picked, DateTime(2027, 1, 7));
  });

  testWidgets('days sit under the right weekday', (tester) async {
    await open(tester);
    // 1 Tahsas 2019 is Thursday 10 December 2026; the week starts on Sunday.
    expect(DateTime(2026, 12, 10).weekday, DateTime.thursday);
    final day = tester.getCenter(find.byKey(const Key('day-2019-4-1')));
    final header = tester.getCenter(find.text('T').last);
    expect(day.dx, moreOrLessEquals(header.dx, epsilon: 1));
  });

  testWidgets('Pagume has 6 days in a leap year and 5 otherwise', (
    tester,
  ) async {
    await open(tester, initial: DateTime(2027, 9, 11));
    expect(text(tester, 'ethiopianSelected'), '6 Pagume 2019');
    expect(find.byKey(const Key('day-2019-13-7')), findsNothing);
    await tester.tap(find.byKey(const Key('nextMonth')));
    await tester.pump();
    expect(find.byKey(const Key('day-2020-1-30')), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(picked, isNull);

    await open(tester, initial: DateTime(2026, 9, 10));
    expect(text(tester, 'ethiopianSelected'), '5 Pagume 2018');
    expect(find.byKey(const Key('day-2018-13-6')), findsNothing);
  });

  testWidgets('days outside the limits cannot be picked', (tester) async {
    await open(
      tester,
      initial: DateTime(2030),
      first: DateTime(2026, 12, 20),
      last: DateTime(2026, 12, 24, 15, 30),
    );
    // Starts on the last allowed day when the given one is too late.
    expect(text(tester, 'ethiopianSelected'), '15 Tahsas 2019');
    await tester.tap(find.byKey(const Key('day-2019-4-16')));
    await tester.tap(find.byKey(const Key('day-2019-4-10')));
    await tester.tap(find.byKey(const Key('nextMonth')));
    await tester.pump();
    expect(text(tester, 'ethiopianSelected'), '15 Tahsas 2019');
    await tester.tap(find.byKey(const Key('day-2019-4-11')));
    await ok(tester);
    expect(picked, DateTime(2026, 12, 20));
  });

  testWidgets('jumps to another year', (tester) async {
    await open(tester);
    await tester.tap(find.byKey(const Key('ethiopianYear')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2021').last);
    await tester.pumpAndSettle();
    // The date moves at once, so OK without tapping a day keeps the new year.
    expect(text(tester, 'ethiopianSelected'), '15 Tahsas 2021');
    await tester.tap(find.byKey(const Key('day-2021-4-14')));
    await ok(tester);
    expect(picked, DateTime(2028, 12, 23));
  });

  testWidgets('fits a small phone with large text', (tester) async {
    tester.view.physicalSize = const Size(320, 560);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await open(tester, locale: 'am');
    expect(tester.takeException(), isNull);
  });

  testWidgets('a range asks for the start, then the end', (tester) async {
    await open(tester, asRange: true, last: DateTime(2026, 12, 24));
    expect(find.text('Start date'), findsOneWidget);
    await tester.tap(find.byKey(const Key('day-2019-4-2')));
    await ok(tester);
    expect(find.text('End date'), findsOneWidget);
    await tester.tap(find.byKey(const Key('day-2019-4-9')));
    await ok(tester);
    expect(
      range,
      DateTimeRange(start: DateTime(2026, 12, 11), end: DateTime(2026, 12, 18)),
    );
  });

  testWidgets('Gregorian landlords keep the usual picker', (tester) async {
    await open(tester, ethiopian: false);
    expect(find.byType(DatePickerDialog), findsOneWidget);
    expect(find.byType(EthiopianDatePicker), findsNothing);
  });

  test('next due date', () {
    expect(nextDueDate(5, DateTime(2026, 12, 5, 14)), DateTime(2026, 12, 5));
    expect(nextDueDate(5, DateTime(2026, 12, 6)), DateTime(2027, 1, 5));
    expect(nextDueDate(30, DateTime(2027, 2, 10)), DateTime(2027, 2, 28));
    expect(nextDueDate(30, DateTime(2027, 1, 31)), DateTime(2027, 2, 28));
  });
}
