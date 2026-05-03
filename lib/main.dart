import 'package:flutter/material.dart';
import 'screens/calculator_screen.dart';



void main() {
  runApp(const HesapMakinesi());
}

class HesapMakinesi extends StatelessWidget {
  const HesapMakinesi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bilimsel Hesap Makinesi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFF1A1A2E),
      ),
      home: const CalculatorScreen(),
    );
  }
}
