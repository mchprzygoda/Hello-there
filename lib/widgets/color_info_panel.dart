import 'package:flutter/material.dart';
import 'package:hello_app/logic/color_formatter.dart';

/// A widget that displays the color information.
class ColorInfoPanel extends StatelessWidget {
  /// The color to display.
  final Color color;
  /// The constructor for the ColorInfoPanel widget.
  const ColorInfoPanel({required this.color, super.key});


  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          ColorFormatter.toHex(color),
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          ColorFormatter.toRgb(color),
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Colors.white70,
          ),
        ),
      ]
    );
  }
}
