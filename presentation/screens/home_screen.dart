import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/weather_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        actions: [
          IconButton(
            icon: Icon(provider.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => provider.toggleDarkMode(),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'City name',
              ),
              onSubmitted: (value) => _search(context),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => _search(context),
              child: const Text('Search'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Center(
                child: _buildBody(provider),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _search(BuildContext context) {
    final city = _controller.text.trim();
    if (city.isEmpty) return;
    Provider.of<WeatherProvider>(context, listen: false).fetchWeather(city);
  }

  Widget _buildBody(WeatherProvider provider) {
    switch (provider.status) {
      case WeatherStateStatus.initial:
        return const Text('Search a city to get current weather', textAlign: TextAlign.center);
      case WeatherStateStatus.loading:
        return const CircularProgressIndicator();
      case WeatherStateStatus.loaded:
        return WeatherCard(weather: provider.weather!);
      case WeatherStateStatus.error:
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 64),
            const SizedBox(height: 12),
            Text(provider.errorMessage ?? 'Unknown error'),
          ],
        );
    }
  }
}
