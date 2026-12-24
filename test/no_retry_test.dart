import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_app/core/api/api_exception.dart';
import 'package:landlord_app/main.dart';

void main() {
  test('a failed load shows its error at once', () async {
    var loads = 0;
    final failing = FutureProvider<int>((ref) async {
      loads++;
      throw ApiException(message: 'offline', isNetworkError: true);
    });
    final container = ProviderContainer(retry: noRetry);
    addTearDown(container.dispose);
    container.listen(failing, (_, _) {});
    await Future<void>.delayed(const Duration(milliseconds: 600));

    expect(loads, 1);
    expect(container.read(failing).hasError, isTrue);
    expect(container.read(failing).isLoading, isFalse);
  });
}
