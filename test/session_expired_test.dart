import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_app/core/offline/response_cache.dart';
import 'package:landlord_app/core/storage/secure_store.dart';
import 'package:landlord_app/features/auth/application/auth_controller.dart';
import 'package:landlord_app/features/auth/data/auth_repository.dart';
import 'package:landlord_app/features/auth/domain/app_user.dart';
import 'package:landlord_app/features/payments/application/pending_payments.dart';
import 'package:mocktail/mocktail.dart';

import 'offline_test.dart' show pending;

class BrokenCacheStore extends MemoryCacheStore {
  @override
  Future<void> clear() => throw Exception('storage');
}

class MockAuthRepository extends Mock implements AuthRepository {}

AppUser user(int id) =>
    AppUser.fromJson({'id': id, 'phone': '+25191100000$id'});

void main() {
  late MockAuthRepository auth;
  late ProviderContainer container;

  setUp(() async {
    auth = MockAuthRepository();
    when(auth.me).thenAnswer((_) async => user(1));
    container = ProviderContainer(
      overrides: [
        keyValueStoreProvider.overrideWithValue(
          MemoryKeyValueStore({'locale': 'en', 'auth_token': 't'}),
        ),
        // Signing out works even when the saved screens can't be cleared.
        cacheStoreProvider.overrideWithValue(BrokenCacheStore()),
        authRepositoryProvider.overrideWithValue(auth),
      ],
    );
    addTearDown(container.dispose);
    await container.read(authControllerProvider.future);
    await container.read(pendingPaymentsProvider.notifier).add(pending('p1'));
    await container.read(authControllerProvider.notifier).sessionExpired();
  });

  Future<List<PendingPayment>> signInAs(int id) async {
    when(() => auth.verify(any(), any(), locale: any(named: 'locale')))
        .thenAnswer(
          (_) async => LoginResult(token: 'new', user: user(id), isNew: false),
        );
    await container.read(authControllerProvider.notifier).verify('x', '123456');
    return container.read(pendingPaymentsProvider.future);
  }

  test(
    'an expired session keeps unsent payments for the same account',
    () async {
      expect(container.read(authControllerProvider).value, isNull);
      expect((await signInAs(1)).single.clientRef, 'p1');
    },
  );

  test('another account never sees them', () async {
    expect(await signInAs(2), isEmpty);
  });
}
