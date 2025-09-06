# Flutter Weather App 🌤️

A simple weather forecast app built with **Flutter**, following **Clean Architecture** principles.  
It integrates with the **OpenWeather API** to fetch real-time weather data.

---

## 📱 Features
- Search for weather by city name
- Display:
  - City name
  - Temperature (°C)
  - Weather condition (with emoji icon)
  - Description (e.g., clear sky)
- Loading & error states
- Dark mode toggle 🌙
- Saves last searched city using `shared_preferences`
- Clean, responsive UI

---

## 🏗️ Architecture
The app is structured into **3 layers**:

### 1. Domain Layer
- **Entity**: `Weather`
- **Use Case**: `GetWeatherByCity`
- **Repository Interface**: `IWeatherRepository`

### 2. Data Layer
- **API Service**: Singleton using `http`
- **Repository Implementation**: `WeatherRepositoryImpl`
- **Mapper**: JSON → Entity

### 3. Presentation Layer
- **State Management**: `Provider`
- **Screens & Widgets**: `HomeScreen`, `WeatherCard`

---

## 🧑‍💻 Tech Stack
- **Flutter**
- **Dart**
- **Provider** (state management)
- **http** (API calls)
- **shared_preferences** (persistent storage)

---

## 🚀 Getting Started

### 1. Clone the repository
```bash
git clone https://github.com/your-username/flutter_weather_app.git
cd flutter_weather_app
```

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Add your OpenWeather API key
- Open `lib/data/datasources/weather_api_service.dart`
- Replace:
```dart
static const String _apiKey = '<YOUR_OPENWEATHER_API_KEY>';
```

### 4. Run the app
```bash
flutter run
```

---

## 🎨 Screenshots (TODO)
| Light Mode | Dark Mode |
|------------|-----------|
| ![Light](screenshots/light.png) | ![Dark](screenshots/dark.png) |

---

## 📦 Optional Extensions
- Add **3-day forecast** with OpenWeather One Call API
- More robust error handling
- Unit tests with mocked repositories

---

## 📜 License
This project is for educational purposes (assignment).  
Feel free to fork and extend it 🚀.
