import '../../domain/entities/weather.dart';
import '../../domain/repositories/iweather_repository.dart';
import '../datasources/weather_api_service.dart';

class WeatherRepositoryImpl implements IWeatherRepository {
  final WeatherApiService apiService;

  WeatherRepositoryImpl({required this.apiService});

  Weather _mapJsonToWeather(Map<String, dynamic> json) {
    final city = json['name'] as String? ?? 'Unknown';
    final main = json['main'] as Map<String, dynamic>? ?? {};
    final weatherList = json['weather'] as List<dynamic>? ?? [];
    final weather0 = weatherList.isNotEmpty ? weatherList[0] as Map<String, dynamic> : {};

    final temp = (main['temp'] as num?)?.toDouble() ?? 0.0;
    final condition = weather0['main'] as String? ?? 'Unknown';
    final description = weather0['description'] as String? ?? '';

    return Weather(
      city: city,
      temperatureCelsius: temp,
      condition: condition,
      description: description,
    );
  }

  @override
  Future<Weather> getWeatherByCity(String city) async {
    final json = await apiService.fetchCurrentWeather(city);
    if (json.containsKey('cod')) {
      final cod = json['cod'];
      if ((cod is int && cod != 200) || (cod is String && cod != '200')) {
        final message = json['message'] ?? 'Unknown error';
        throw Exception('API error: $message');
      }
    }

    return _mapJsonToWeather(json);
  }
}
