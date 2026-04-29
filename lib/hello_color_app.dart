import 'package:flutter/material.dart';
import 'package:hello_app/presentation/home_screen.dart';

/// The main application widget.
class HelloColorApp extends StatelessWidget {
  /// The constructor for the HelloColorApp widget.
  const HelloColorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hello Color App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
