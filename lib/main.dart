// main.dart
import 'package:flutter/material.dart';
import 'package:weatherapp/screens/home_bage.dart';


void main() {
  runApp(const DarkLuxuryWeatherApp());
}

class DarkLuxuryWeatherApp extends StatelessWidget {
  const DarkLuxuryWeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dark Luxury Weather',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B0B0D),
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFF00C6FB),
          secondary: const Color(0xFF1A1C22),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontFamily: 'Poppins',
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 40,
          ),
          bodyMedium: TextStyle(
            color: Color(0xFFAAAAAA),
            fontSize: 16,
          ),
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}
