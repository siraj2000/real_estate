import 'package:flutter/material.dart';

/// Uppercase section title used across list / form screens.
class ScreenSectionLabel extends StatelessWidget {
  const ScreenSectionLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.55,
          color: Colors.black45,
        ),
      ),
    );
  }
}
