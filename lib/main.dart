import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:onbir_stepik/models/weather_forecast_daily.dart';

import 'screens/weather_forecast_screen.dart';

void main() {
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherForecastScreen(),
    );
  }
}
