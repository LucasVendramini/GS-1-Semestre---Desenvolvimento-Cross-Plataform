import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const AegisOrbitAppMain());
}

class AegisOrbitAppMain extends StatelessWidget {
  const AegisOrbitAppMain({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AegisOrbitApp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF0277BD),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),
      home: const SplashScreen(),
    );
  }
}