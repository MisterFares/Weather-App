import '../repositories/iweather_repository.dart';
import '../entities/weather.dart';

class GetWeatherByCity {
  final IWeatherRepository repository;

  GetWeatherByCity(this.repository);

  Future<Weather> call(String city) async {
    return await repository.getWeatherByCity(city);
  }
}
