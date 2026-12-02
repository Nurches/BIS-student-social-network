import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';

/// Brief §7: asked after the first login, with one sentence saying why —
/// never on a cold start before the student knows what the app is.
Future<bool> showNotificationPermissionPrompt(BuildContext context) async {
  final allow = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      icon: const Icon(Icons.notifications_active_outlined),
      title: Text(context.l10n.notifPromptTitle),
      content: Text(context.l10n.notifPromptBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(context.l10n.notNow),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(context.l10n.turnOn),
        ),
      ],
    ),
  );
  return allow ?? false;
}
