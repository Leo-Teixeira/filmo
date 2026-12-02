import 'package:flutter/material.dart';

class ButtonWidget extends StatelessWidget {
  const ButtonWidget({
    super.key,
    required this.onPressed,
    required this.child,
    this.color,
    this.onHover,
  });

  final Function() onPressed;
  final Widget child;
  final Color? color;
  final Function(bool)? onHover;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: const Size.fromHeight(52),
      ),
      onPressed: onPressed,
      child: child,
    );
  }
}
