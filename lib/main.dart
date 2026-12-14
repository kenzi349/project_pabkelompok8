import 'package:flutter/material.dart';
import 'screens/main_navigation.dart';

void main() {
  runApp(const SacurasahApp());
}

class SacurasahApp extends StatelessWidget {
  const SacurasahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sacurasah: Jelajah Air Terjun Sumatera',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D6E4E),
          primary: const Color(0xFF0D6E4E),
          surface: const Color(0xFFF3F8F6),
        ),
        scaffoldBackgroundColor: const Color(0xFFF3F8F6),
      ),
      home: const MainNavigation(),
    );
  }
}