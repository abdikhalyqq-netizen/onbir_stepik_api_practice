import 'package:flutter/material.dart';
import 'package:onbir_stepik/models/forecast_list.dart';
import 'package:onbir_stepik/utilities/constants.dart';
import 'package:onbir_stepik/utilities/forecasr_util.dart';

class BottomListView extends StatelessWidget {
  final AsyncSnapshot<ForecastList> snapshot;
  const BottomListView({required this.snapshot});

  @override
  Widget build(BuildContext context) {
    var days = snapshot.data!.days;

    return Column(
      children: <Widget>[
        Text(
          '5-DAY WEATHER FORECAST',
          style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10.0),
        Container(
          height: 190.0,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: AlwaysScrollableScrollPhysics(),
            itemCount: days.length,
            itemBuilder: (context, index) {
              var item = days[index];
              var date = DateTime.fromMillisecondsSinceEpoch(item.dt * 1000);
              var icon =
                  '${Constants.WEATHER_WEATHER_IMAGES_URL}${item.icon}.png';

              return Container(
                width: 150.0,
                margin: EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      Util.getDayName(date),
                      style: TextStyle(color: Colors.white, fontSize: 16.0),
                    ),
                    Image.network(icon),
                    Text(
                      '${item.temp.toStringAsFixed(0)} °C',
                      style: TextStyle(color: Colors.white, fontSize: 22.0),
                    ),
                    Text(
                      item.description,
                      style: TextStyle(color: Colors.white, fontSize: 12.0),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
