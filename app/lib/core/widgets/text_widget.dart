import 'package:flutter/material.dart';

class TextWidget extends StatelessWidget {
  const TextWidget({super.key, required this.content});

  final String content;
  // rajouter la taille du texte + la typo si il y'en a plusieurs

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      content,
      textAlign: TextAlign.center,
      style: theme.textTheme.headlineLarge?.copyWith(
        fontWeight: FontWeight.w800,
      ),
    );
  }
}
