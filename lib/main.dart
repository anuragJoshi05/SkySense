import 'package:flutter/material.dart';
import 'package:sky_sense/home.dart';
import 'package:sky_sense/loading.dart';

void main() {
  runApp(const SkySenseApp());
}

class SkySenseApp extends StatelessWidget {
  const SkySenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6C5CE7)),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF9C88FF),
          secondary: Color(0xFF00D2FF),
          surface: Color(0xFF161A2E),
        ),
        scaffoldBackgroundColor: const Color(0xFF0A1026),
      ),
      routes: {
        '/': (context) => const Loading(),
        '/home': (context) => Home(),
        '/loading': (context) => const Loading(),
      },
    );
  }
}
