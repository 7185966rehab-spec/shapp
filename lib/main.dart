import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';

void main() {
  runApp(const ShigafaGiftApp());
}

class ShigafaGiftApp extends StatelessWidget {
  const ShigafaGiftApp({super.key});

  @override
  Widget build(BuildContext context) {
    const mauvePrimary = Color(0xFF7B4B7A);
    const roseAccent = Color(0xFFD98CB3);
    const softCream = Color(0xFFFFFAF7);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'شغف للهدايا',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: softCream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: mauvePrimary,
          primary: mauvePrimary,
          secondary: roseAccent,
          surface: softCream,
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}