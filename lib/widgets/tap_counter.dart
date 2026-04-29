import 'package:flutter/material.dart';

/// A widget that displays the number of taps.
class TapCounter extends StatelessWidget {
  /// The number of taps.
  final int tapCount;

  /// The constructor for the TapCounter widget.
  const TapCounter({required this.tapCount, super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Taps: $tapCount',
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: Colors.white70,
      ),
    );
  }
}
