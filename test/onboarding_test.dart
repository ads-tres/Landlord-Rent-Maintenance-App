import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:landlord_app/core/storage/secure_store.dart';
import 'package:landlord_app/features/leases/data/leases_repository.dart';
import 'package:landlord_app/features/leases/domain/lease.dart';
import 'package:landlord_app/features/onboarding/data/onboarding_repository.dart';
import 'package:landlord_app/features/onboarding/presentation/onboarding_screen.dart';
import 'package:landlord_app/features/properties/data/properties_repository.dart';
import 'package:landlord_app/features/properties/domain/property.dart';
import 'package:landlord_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

import 'leases_test.dart' show leaseJson;

class MockOnboardingRepository extends Mock implements OnboardingRepository {}

class MockLeasesRepository extends Mock implements LeasesRepository {}

class MockPropertiesRepository extends Mock implements PropertiesRepository {}

Property property(int id) => Property.fromJson({'id': id, 'name': 'P$id'});

Onboarding onboarding({
  bool dismissed = false,
  bool completed = false,
  bool units = false,
  int? leaseId,
}) => Onboarding.fromJson({
  'steps': [
    {'key': 'profile', 'done': true, 'optional': false},
    {'key': 'property', 'done': true, 'optional': false},
    {'key': 'units', 'done': units, 'optional': false},
    {'key': 'lease', 'done': leaseId != null, 'optional': false},
    {'key': 'tenant_page', 'done': false, 'optional': false},
    {'key': 'telegram', 'done': false, 'optional': true},
  ],
  'done_count': completed ? 3 : 2,
  'total': 3,
  'completed': completed,
  'dismissed': dismissed,
  'first_lease_id': leaseId,
});

Widget app(
  MockOnboardingRepository repo,
  Widget home, {
  List<String>? visited,
  MockPropertiesRepository? properties,
  MockLeasesRepository? leases,
}) {
  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (_, _) => home),
      GoRoute(path: '/setup', builder: (_, _) => const OnboardingScreen()),
      GoRoute(
        path: '/properties',
        builder: (_, _) {
          visited?.add('/properties');
          return const Text('properties');
        },
        routes: [
          GoRoute(
            path: ':id',
            builder: (_, state) {
              visited?.add(state.uri.path);
              return const Text('property');
            },
          ),
        ],
      ),
    ],
  );
  return ProviderScope(
    overrides: [
      keyValueStoreProvider.overrideWithValue(
        MemoryKeyValueStore({'locale': 'en'}),
      ),
      onboardingRepositoryProvider.overrideWithValue(repo),
      if (properties != null)
        propertiesRepositoryProvider.overrideWithValue(properties),
      if (leases != null) leasesRepositoryProvider.overrideWithValue(leases),
    ],
    child: MaterialApp.router(
      locale: const Locale('en'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
    ),
  );
}

void main() {
  testWidgets('home card shows progress and opens the checklist', (
    tester,
  ) async {
    final repo = MockOnboardingRepository();
    when(repo.get).thenAnswer((_) async => onboarding());
    final visited = <String>[];

    final properties = MockPropertiesRepository();
    when(properties.list).thenAnswer((_) async => [property(1), property(2)]);
    await tester.pumpWidget(
      app(
        repo,
        const Scaffold(body: OnboardingCard()),
        visited: visited,
        properties: properties,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('2 of 3 done'), findsOneWidget);

    await tester.tap(find.byKey(const Key('onboardingCard')));
    await tester.pumpAndSettle();
    expect(find.text('Add the rooms or apartments'), findsOneWidget);
    expect(find.text('Connect Telegram (optional)'), findsOneWidget);

    // A done step can't be tapped; an open one goes to the right screen.
    await tester.tap(find.byKey(const Key('setupStep-units')));
    await tester.pumpAndSettle();
    expect(visited, ['/properties']);
  });

  testWidgets('a step tapped too early says what comes first', (tester) async {
    final repo = MockOnboardingRepository();
    when(repo.get).thenAnswer((_) async => onboarding());
    final visited = <String>[];
    await tester.pumpWidget(
      app(repo, const OnboardingScreen(), visited: visited),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('setupStep-lease')));
    await tester.pumpAndSettle();
    expect(find.text('Do step 3 first.'), findsOneWidget);

    await tester.tap(find.byKey(const Key('setupStep-tenant_page')));
    await tester.pumpAndSettle();
    expect(find.text('Do step 4 first.'), findsOneWidget);
    expect(visited, isEmpty);
  });

  testWidgets('with one property, steps open its form or page', (tester) async {
    final repo = MockOnboardingRepository();
    when(repo.get).thenAnswer((_) async => onboarding());
    final properties = MockPropertiesRepository();
    when(properties.list).thenAnswer((_) async => [property(1)]);
    final visited = <String>[];
    await tester.pumpWidget(
      app(
        repo,
        const OnboardingScreen(),
        visited: visited,
        properties: properties,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('setupStep-units')));
    await tester.pumpAndSettle();
    expect(find.text('Bedrooms'), findsOneWidget); // the add-home form
    Navigator.of(tester.element(find.text('Bedrooms'))).pop();
    await tester.pumpAndSettle();

    when(repo.get).thenAnswer((_) async => onboarding(units: true));
    await tester.fling(find.byType(ListView), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('setupStep-lease')));
    await tester.pumpAndSettle();
    expect(visited, contains('/properties/1'));
  });

  testWidgets('the tenant page is sent from the list itself', (tester) async {
    final repo = MockOnboardingRepository();
    when(repo.get).thenAnswer((_) async => onboarding(units: true, leaseId: 7));
    final leases = MockLeasesRepository();
    when(() => leases.get(7)).thenAnswer(
      (_) async =>
          Lease.fromJson({...leaseJson, 'portal_url': 'https://x.test/t/abc'}),
    );
    when(() => leases.sendPortalLink(any())).thenAnswer((_) async {});
    await tester.pumpWidget(
      app(repo, const OnboardingScreen(), leases: leases),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('setupStep-tenant_page')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('sendPortalLink')));
    await tester.pumpAndSettle();
    verify(() => leases.sendPortalLink(any())).called(1);
    expect(find.byKey(const Key('portalLinkCard')), findsNothing);
    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets('card is hidden once dismissed or complete', (tester) async {
    for (final o in [
      onboarding(dismissed: true),
      onboarding(completed: true),
    ]) {
      final repo = MockOnboardingRepository();
      when(repo.get).thenAnswer((_) async => o);
      await tester.pumpWidget(
        app(repo, const Scaffold(body: OnboardingCard())),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('onboardingCard')), findsNothing);
    }
  });

  testWidgets('hide dismisses the checklist', (tester) async {
    final repo = MockOnboardingRepository();
    when(repo.get).thenAnswer((_) async => onboarding());
    when(repo.dismiss).thenAnswer((_) async => onboarding(dismissed: true));

    await tester.pumpWidget(app(repo, const Scaffold(body: OnboardingCard())));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('onboardingCard')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('hideSetup')));
    await tester.pumpAndSettle();
    verify(repo.dismiss).called(1);
  });
}
