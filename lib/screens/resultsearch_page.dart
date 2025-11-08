// screens/resultsearch_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weatherapp/modles/weather_model.dart';
import '../services/weather_service.dart';
import 'searchcity_page.dart';

class WeatherScreen extends StatefulWidget {
  final String cityName;
  const WeatherScreen({Key? key, required this.cityName}) : super(key: key);

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  late Future<WeatherResponse> weatherFuture;
  final WeatherService _weatherService = WeatherService();

  @override
  void initState() {
    super.initState();
    weatherFuture = _weatherService.fetchWeather(CityName: widget.cityName);
  }

  String formatDateTime() {
    final now = DateTime.now();
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(now);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0D),
      body: SafeArea(
        child: FutureBuilder<WeatherResponse>(
          future: weatherFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFF00C6FB)),
              );
            } else if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            } else if (snapshot.hasData) {
              final weather = snapshot.data!;
              return Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    // Top Row: Back button & city
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => SearchCityScreen()),
                            );
                          },
                          icon: const Icon(Icons.arrow_back,
                              color: Color(0xFF00C6FB)),
                        ),
                        Column(
                          children: [
                            Text(
                              weather.location.name,
                              style: const TextStyle(
                                fontSize: 26,
                                color: Color(0xFF00C6FB),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              formatDateTime(),
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 14),
                            ),
                          ],
                        ),
                        const SizedBox(width: 40),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // Weather Icon
                    Image.network(weather.current.conditionIcon, scale: 0.5),

                    const SizedBox(height: 10),

                    // Temperature & Condition
                    Text(
                      "${weather.current.tempC}°C",
                      style: const TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    Text(
                      weather.current.conditionText,
                      style: const TextStyle(
                          fontSize: 22, color: Colors.grey, letterSpacing: 1),
                    ),

                    const SizedBox(height: 40),

                    // Details Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _detail(Icons.water_drop, "Humidity",
                            "${weather.current.humidity}%"),
                        _detail(Icons.air, "Wind",
                            "${weather.current.windKph.toStringAsFixed(1)} km/h"),
                        _detail(Icons.thermostat, "Feels",
                            "${weather.current.feelsLikeC}°C"),
                      ],
                    ),

                    const SizedBox(height: 40),

                    // Extra Info
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF1A1C22), Color(0xFF0B0B0D)],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFF00C6FB)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Additional Info",
                            style: const TextStyle(
                                color: Color(0xFF00C6FB),
                                fontSize: 18,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 10),
                          Text(
                              "Country: ${weather.location.country}",
                              style: const TextStyle(color: Colors.white)),
                          Text(
                              "Temperature feels like: ${weather.current.feelsLikeC}°C",
                              style: const TextStyle(color: Colors.white)),
                          Text(
                              "Wind Speed: ${weather.current.windKph} km/h",
                              style: const TextStyle(color: Colors.white)),
                          Text(
                              "Humidity: ${weather.current.humidity}%",
                              style: const TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return const Center(child: Text("No data"));
            }
          },
        ),
      ),
    );
  }

  Widget _detail(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF00C6FB), size: 28),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white)),
        Text(value, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
