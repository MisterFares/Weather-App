import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherApiService {
  WeatherApiService._privateConstructor();
  static final WeatherApiService _instance = WeatherApiService._privateConstructor();
  factory WeatherApiService() => _instance;

  static const String _apiKey = 'eb7d610e98c4fd5609734b496e166061';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  Future<Map<String, dynamic>> fetchCurrentWeather(String city) async {
    final uri = Uri.parse('$_baseUrl/weather?q=$city&appid=$_apiKey&units=metric');
    final response = await http.get(uri);
    if (response.statusCode == 200) {
      return json.decode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception('Failed to fetch weather: HTTP ${response.statusCode}');
    }
  }
}
