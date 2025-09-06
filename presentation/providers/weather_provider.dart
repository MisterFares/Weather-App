import 'package:flutter/material.dart';
import '../../domain/usecases/get_weather_by_city.dart';
import '../../data/datasources/weather_api_service.dart';
import '../../data/repositories/weather_repository_impl.dart';
import '../../domain/entities/weather.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum WeatherStateStatus { initial, loading, loaded, error }

class WeatherProvider extends ChangeNotifier {
  Weather? _weather;
  Weather? get weather => _weather;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  WeatherStateStatus _status = WeatherStateStatus.initial;
  WeatherStateStatus get status => _status;

  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  final GetWeatherByCity _getWeatherUseCase;

  WeatherProvider()
      : _getWeatherUseCase = GetWeatherByCity(
            WeatherRepositoryImpl(apiService: WeatherApiService()));

  Future<void> fetchWeather(String city) async {
    _status = WeatherStateStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final w = await _getWeatherUseCase.call(city);
      _weather = w;
      _status = WeatherStateStatus.loaded;
      await _saveLastCity(city);
    } catch (e) {
      _errorMessage = e.toString();
      _status = WeatherStateStatus.error;
    }

    notifyListeners();
  }

  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  Future<void> _saveLastCity(String city) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('last_city', city);
  }

  Future<void> loadLastCity() async {
    final prefs = await SharedPreferences.getInstance();
    final last = prefs.getString('last_city');
    if (last != null && last.isNotEmpty) {
      await fetchWeather(last);
    }
  }
}
