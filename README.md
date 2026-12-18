# Weather App (Flutter)

A simple weather app built with Flutter and the OpenWeatherMap API.
I made it while following the Flutter course on Stepik (chapter 11, "Practice: Weather App"),
and then fixed and extended parts of it on my own.

## Features

- Current weather: city, country, date, temperature, description and icon
- Details: feels like, humidity, pressure, wind speed
- 5-day forecast in a horizontally scrollable list
- Search weather by city name (second screen, result sent back with `Navigator.pop`)
- Weather by device location (`geolocator` package)
- Loading spinner and simple error messages

## What I practised

- Making HTTP requests with the `http` package
- Parsing JSON into Dart model classes
- `FutureBuilder` and handling loading, data and error states
- Splitting the UI into separate widgets (`CityView`, `TempView`, `DetailView`, `BottomListView`)
- `ListView.builder` with horizontal scrolling
- Navigation between screens and returning data
- Asking for location permission on iOS (`Info.plist`)
- Debugging: reading status codes and responses to find why a request failed

## Project structure

```
lib/
├── api/weather_api.dart
├── models/
├── screens/
├── utilities/
├── widgets/
└── main.dart
```

## How to run

1. Get a free API key at [openweathermap.org](https://openweathermap.org/api).
2. Open `lib/utilities/constants.dart` and replace `YOUR_API_KEY` with your key:
   ```dart
   static const String WEATHER_APP_ID = 'YOUR_API_KEY';
   ```
3. Run:
   ```
   flutter pub get
   flutter run
   ```

For location on the iOS simulator, set a location in
**Features → Location → Custom Location** and allow the permission.

## Notes

- The free OpenWeatherMap plan gives a 5-day forecast, not 7 days.
- Do not commit your real API key to GitHub.

## Tech

Flutter, Dart, `http`, `geolocator`, `flutter_spinkit`, `intl`
