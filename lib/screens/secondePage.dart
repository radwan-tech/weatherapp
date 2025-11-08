// screens/secondePage.dart
import 'package:flutter/material.dart';
import 'searchcity_page.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  void _openSearch(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) =>  SearchCityScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF111217), Color(0xFF1A1C22)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Weather",
                      style: TextStyle(
                        fontSize: 28,
                        color: Color(0xFF00C6FB),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: () => _openSearch(context),
                      icon: const Icon(Icons.search_rounded, size: 28),
                      color: const Color(0xFF00C6FB),
                    ),
                  ],
                ),
                const SizedBox(height: 50),
                const Icon(Icons.cloud, size: 120, color: Color(0xFF00C6FB)),
                const SizedBox(height: 30),
                const Text(
                  "Tap the search icon to select a city",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

