import 'package:flutter/material.dart';
import 'package:onbir_stepik/models/weather_forecast_daily.dart';
import 'package:onbir_stepik/utilities/constants.dart';

class TempView extends StatelessWidget {
  final AsyncSnapshot<WeatherForecast> snapshot;
  const TempView({required this.snapshot});

  @override
  Widget build(BuildContext context) {
    var weather = snapshot.data!.weather![0];
    var icon = '${Constants.WEATHER_WEATHER_IMAGES_URL}${weather.icon}.png';
    var temp = snapshot.data!.main!.temp!.toStringAsFixed(0);
    var description = weather.description;

    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Image.network(icon, scale: 0.4),
          SizedBox(width: 20.0),
          Column(
            children: <Widget>[
              Text('$temp °C', style: TextStyle(fontSize: 54.0)),
              Text('$description', style: TextStyle(fontSize: 18.0)),
            ],
          ),
        ],
      ),
    );
  }
}
