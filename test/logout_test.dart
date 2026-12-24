import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_app/core/offline/outbox.dart';
import 'package:landlord_app/core/offline/response_cache.dart';
import 'package:landlord_app/core/storage/secure_store.dart';
import 'package:landlord_app/features/auth/data/auth_repository.dart';
import 'package:landlord_app/features/auth/domain/app_user.dart';
import 'package:landlord_app/features/home/settings_screen.dart';
import 'package:landlord_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository auth;

  Future<void> open(WidgetTester tester, {bool unsent = false}) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    auth = MockAuthRepository();
    when(() => auth.me()).thenAnswer(
      (_) async => AppUser.fromJson({'id': 1, 'phone': '+251911000000'}),
    );
    when(() => auth.logout()).thenAnswer((_) async {});
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          keyValueStoreProvider.overrideWithValue(
            MemoryKeyValueStore({
              'locale': 'en',
              'auth_token': 't',
              if (unsent)
                outboxKey: jsonEncode([
                  OutboxItem(
                    kind: OutboxKind.expense,
                    clientRef: 'a',
                    createdAt: DateTime(2026, 12),
                    title: 'Repair',
                    subtitle: 'House',
                    fields: const {'amount': 100},
                    photos: const [],
                  ).toJson(),
                ]),
            }),
          ),
          cacheStoreProvider.overrideWithValue(MemoryCacheStore()),
          authRepositoryProvider.overrideWithValue(auth),
        ],
        child: const MaterialApp(
          locale: Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: SettingsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Log out'));
    await tester.pumpAndSettle();
  }

  testWidgets('logging out asks first', (tester) async {
    await open(tester);
    expect(find.textContaining('SMS code'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    verifyNever(() => auth.logout());

    await tester.tap(find.text('Log out'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirmLogout')));
    await tester.pumpAndSettle();
    verify(() => auth.logout()).called(1);
  });

  testWidgets('logging out warns about entries not sent yet', (tester) async {
    await open(tester, unsent: true);
    expect(
      find.textContaining('1 entry has not been sent yet'),
      findsOneWidget,
    );
    expect(find.text('Delete and log out'), findsOneWidget);
    verifyNever(() => auth.logout());
  });
}
