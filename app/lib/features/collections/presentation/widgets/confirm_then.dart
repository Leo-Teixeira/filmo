import 'package:flutter/material.dart';

import '../../../../core/network/api_failure.dart';

/// Asks [question], runs [mutation] only on confirm, and shows its failure in a snackbar.
Future<void> confirmThen(
  BuildContext context,
  String question,
  Future<void> Function() mutation,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      content: Text(question),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Annuler'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Confirmer'),
        ),
      ],
    ),
  );
  if (confirmed != true) return;
  try {
    await mutation();
  } catch (e) {
    messenger.showSnackBar(SnackBar(content: Text(userMessage(e))));
  }
}
