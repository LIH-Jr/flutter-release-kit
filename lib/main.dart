import 'package:flutter/material.dart';

import 'release/release_screen.dart';

void main() => runApp(const ReleaseKitApp());

class ReleaseKitApp extends StatelessWidget {
  const ReleaseKitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Release Kit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: const Color(0xFFFF7A50),
        scaffoldBackgroundColor: const Color(0xFF0E0E0C),
      ),
      home: const ReleaseScreen(),
    );
  }
}
