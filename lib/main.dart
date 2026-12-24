import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/api/api_client.dart';
import 'core/push/push_service.dart';
import 'features/auth/application/auth_controller.dart';

/// Riverpod loads a failed screen ten more times before showing the error, which is minutes of
/// loading on a dead connection. Screens have a "Try again" button instead.
Duration? noRetry(int count, Object error) => null;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Push is optional: builds without Firebase settings run without it.
  final push = await FirebasePushService.start();

  runApp(
    ProviderScope(
      retry: noRetry,
      overrides: [
        if (push != null) pushServiceProvider.overrideWithValue(push),
        // When the server rejects the token, return to login; unsent entries are kept.
        unauthorizedHandlerProvider.overrideWith(
          (ref) =>
              () => ref.read(authControllerProvider.notifier).sessionExpired(),
        ),
      ],
      child: const KirayApp(),
    ),
  );
}
