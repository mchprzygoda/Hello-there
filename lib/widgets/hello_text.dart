import 'package:flutter/material.dart';

/// A widget that displays the hello text.
class HelloText extends StatelessWidget {
  /// The constructor for the HelloText widget.
  const HelloText({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Hello there',
      style: TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
      textAlign: TextAlign.center,
    );
  }
}
