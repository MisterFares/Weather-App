import 'package:flutter/material.dart';
import '../../domain/entities/weather.dart';

String _conditionToEmoji(String condition) {
  final c = condition.toLowerCase();
  if (c.contains('clear')) return '☀️';
  if (c.contains('cloud')) return '☁️';
  if (c.contains('rain')) return '🌧️';
  if (c.contains('snow')) return '❄️';
  if (c.contains('storm') || c.contains('thunder')) return '⛈️';
  if (c.contains('mist') || c.contains('fog')) return '🌫️';
  return '🌤️';
}

class WeatherCard extends StatelessWidget {
  final Weather weather;
  const WeatherCard({Key? key, required this.weather}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(weather.city, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text('${weather.temperatureCelsius.toStringAsFixed(1)} °C', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 12),
            Text(_conditionToEmoji(weather.condition), style: const TextStyle(fontSize: 36)),
            const SizedBox(height: 8),
            Text(weather.description, style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}
