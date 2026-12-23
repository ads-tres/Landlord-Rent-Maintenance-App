import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_app/l10n/app_localizations_am.dart';

void main() {
  // Amharic plural rules put 0 in the same group as 1, so a text without its own
  // zero form shows "1" when the count is 0.
  test('every Amharic count has a zero form', () {
    final arb = jsonDecode(
      File('lib/l10n/app_am.arb').readAsStringSync(),
    ) as Map<String, dynamic>;
    final missing = [
      for (final MapEntry(:key, :value) in arb.entries)
        if (value is String &&
            value.contains(', plural,') &&
            !value.contains('=0{'))
          key,
    ];
    expect(missing, isEmpty);
  });

  test('zero days empty does not read as one day', () {
    final l10n = AppLocalizationsAm();
    expect(l10n.daysEmptyCount(0), '0 ቀናት ባዶ');
    expect(l10n.daysEmptyCount(1), '1 ቀን ባዶ');
    expect(l10n.daysEmptyCount(5), '5 ቀናት ባዶ');
  });
}
