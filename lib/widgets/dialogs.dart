import 'package:material_ui/material_ui.dart';

import '../helpers/session_api.dart';
import '../l10n/l10n.dart';

Future<bool> confirm(
  BuildContext context, {
  required String title,
  required String content,
  String? yes,
  String? no,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(content),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(no ?? context.l10n.no),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(yes ?? context.l10n.yes),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}

/// Runs a game action; if the backend refuses, says why and returns `false`.
Future<bool> tryGameAction(
  BuildContext context,
  Future<void> Function() action,
) async {
  final l10n = context.l10n;
  final messenger = ScaffoldMessenger.of(context);
  try {
    await action();
    return true;
  } on SessionException catch (error) {
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.sessionProblem(error.problem))),
    );
    return false;
  }
}
