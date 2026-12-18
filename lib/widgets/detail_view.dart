import 'package:flutter/material.dart';
import 'package:onbir_stepik/models/weather_forecast_daily.dart';
import 'package:onbir_stepik/utilities/forecasr_util.dart';

class DetailView extends StatelessWidget {
  final AsyncSnapshot<WeatherForecast> snapshot;
  const DetailView({required this.snapshot});

  @override
  Widget build(BuildContext context) {
    var feelsLike = snapshot.data!.main!.feelsLike ?? 0;
    var humidity = snapshot.data!.main!.humidity ?? 0;
    var pressure = snapshot.data!.main!.pressure ?? 0;
    var windSpeed = snapshot.data!.wind!.speed ?? 0;

    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget>[
          Util.getItem(Icons.thermostat, feelsLike.toStringAsFixed(0), '°C'),
          Util.getItem(Icons.water_drop, '$humidity', '%'),
          Util.getItem(Icons.speed, '$pressure', 'hPa'),
          Util.getItem(Icons.air, windSpeed.toStringAsFixed(1), 'm/s'),
        ],
      ),
    );
  }
}
