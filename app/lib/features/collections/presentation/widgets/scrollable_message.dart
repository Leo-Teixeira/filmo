import 'package:flutter/material.dart';

/// Scrollable so pull-to-refresh also works on the empty and error states.
class ScrollableMessage extends StatelessWidget {
  const ScrollableMessage(this.text, {super.key, this.action});

  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(32),
      children: [
        Text(text, textAlign: TextAlign.center),
        if (action != null) Center(child: action),
      ],
    );
  }
}
