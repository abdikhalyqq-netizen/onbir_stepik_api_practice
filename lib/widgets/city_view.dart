import 'package:flutter/material.dart';
import 'package:onbir_stepik/models/weather_forecast_daily.dart';
import 'package:onbir_stepik/utilities/forecasr_util.dart';

class CityView extends StatelessWidget {
  final AsyncSnapshot<WeatherForecast> snapshot;
  const CityView({required this.snapshot});

  @override
  Widget build(BuildContext context) {
    if (!snapshot.hasData) {
      return Center(child: CircularProgressIndicator());
    }

    var city = snapshot.data!.name;
    var country = snapshot.data!.sys?.country;
    var formattedDate = DateTime.fromMillisecondsSinceEpoch(
      (snapshot.data!.dt ?? 0) * 1000,
    );

    return Container(
      child: Column(
        children: <Widget>[
          Text(
            '$city, $country',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 28.0,
              color: Colors.black,
            ),
          ),
          Text(
            '${Util.getFormattedDate(formattedDate)}',
            style: TextStyle(fontSize: 15.0),
          ),
        ],
      ),
    );
  }
}
