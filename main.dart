import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_weather_app/presentation/providers/weather_provider.dart';
import 'package:flutter_weather_app/presentation/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WeatherProvider()..loadLastCity(),
      child: Consumer<WeatherProvider>(
        builder: (context, provider, _) {
          return MaterialApp(
            title: 'Weather App',
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            themeMode: provider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
