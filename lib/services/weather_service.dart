// services/weather_service.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weatherapp/modles/weather_model.dart';


class WeatherService {
  final String apiKey = "26afe91de75246be93a130701252007"; // ضع مفتاحك هنا

  Future<WeatherResponse> fetchWeather({required String CityName}) async {
  final url = Uri.parse(
    "https://api.weatherapi.com/v1/current.json?key=$apiKey&q=$CityName&aqi=no",
  );

  final response = await http.get(url);
  if (response.statusCode == 200) {
    final jsonBody = jsonDecode(response.body);
    return WeatherResponse.fromJson(jsonBody);
  } else {
    throw Exception("Failed to load weather data (${response.statusCode})");
  }
}

}
