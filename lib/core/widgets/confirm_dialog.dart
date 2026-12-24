import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Asks before something that can't be undone. True only when the person confirms.
Future<bool> confirmDialog(
  BuildContext context, {
  required String message,
  required String action,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(AppLocalizations.of(context).cancel),
          ),
          FilledButton(
            key: const Key('confirmAction'),
            onPressed: () => Navigator.pop(context, true),
            child: Text(action),
          ),
        ],
      ),
    ) ??
    false;
