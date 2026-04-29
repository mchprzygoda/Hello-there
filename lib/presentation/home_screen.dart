import 'package:flutter/material.dart';
import 'package:hello_app/logic/color_generator.dart';
import 'package:hello_app/widgets/color_info_panel.dart';
import 'package:hello_app/widgets/hello_text.dart';
import 'package:hello_app/widgets/tap_counter.dart';

/// A widget that displays the home screen.
class HomeScreen extends StatefulWidget {
  /// The constructor for the HomeScreen widget.
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ColorGenerator _colorGenerator = ColorGenerator();

  Color _backgroundColor = Colors.black;
  int _tapCounter = 0;

  void _changeBackgroundColor() {
    setState(() {
      _backgroundColor = _colorGenerator.generate();
      _tapCounter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _changeBackgroundColor,
      child: Scaffold(
        backgroundColor: _backgroundColor,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const HelloText(),
                const SizedBox(height: 24),
                ColorInfoPanel(color: _backgroundColor),
                const SizedBox(height: 16),
                TapCounter(tapCount: _tapCounter),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
