import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:onbir_stepik/api/weather_api.dart';
import 'package:onbir_stepik/models/forecast_list.dart';
import 'package:onbir_stepik/models/weather_forecast_daily.dart';
import 'package:onbir_stepik/screens/city_screen.dart';
import 'package:onbir_stepik/utilities/location.dart';
import 'package:onbir_stepik/widgets/bottom_list_view.dart';
import 'package:onbir_stepik/widgets/city_view.dart';
import 'package:onbir_stepik/widgets/detail_view.dart';
import 'package:onbir_stepik/widgets/temp_view.dart';

class WeatherForecastScreen extends StatefulWidget {
  const WeatherForecastScreen({super.key});

  @override
  State<WeatherForecastScreen> createState() => _WeatherForecastScreenState();
}

class _WeatherForecastScreenState extends State<WeatherForecastScreen> {
  late Future<WeatherForecast> forecastObject;
  late Future<ForecastList> listObject;
  String _cityName = 'Kaskelen';

  @override
  void initState() {
    super.initState();
    forecastObject = WeatherApi().fetchWeatherForecastWithCity(
      cityName: _cityName,
    );
    listObject = WeatherApi().fetchForecastList(cityName: _cityName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          "openweathermap.org",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () async {
            try {
              var position = await Location.getCurrentPosition();
              if (position == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('No access to location')),
                );
                return;
              }
              setState(() {
                forecastObject = WeatherApi().fetchWeatherForecastWithLocation(
                  lat: position.latitude,
                  lon: position.longitude,
                );
                listObject = WeatherApi().fetchForecastListWithLocation(
                  lat: position.latitude,
                  lon: position.longitude,
                );
              });
            } catch (e) {
              print('LOCATION ERROR: $e');
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text('Error: $e')));
            }
          },
          icon: Icon(Icons.my_location, color: Colors.white),
        ),
        actions: <Widget>[
          IconButton(
            onPressed: () async {
              var tappedName = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CityScreen()),
              );
              if (tappedName != null && tappedName != '') {
                setState(() {
                  _cityName = tappedName;
                  forecastObject = WeatherApi().fetchWeatherForecastWithCity(
                    cityName: _cityName,
                  );
                  listObject = WeatherApi().fetchForecastList(
                    cityName: _cityName,
                  );
                });
              }
            },
            icon: Icon(Icons.location_city, color: Colors.white),
          ),
        ],
      ),
      body: ListView(
        children: <Widget>[
          Container(
            child: FutureBuilder<WeatherForecast>(
              future: forecastObject,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return Column(
                    children: <Widget>[
                      SizedBox(height: 50.0),
                      CityView(snapshot: snapshot),
                      SizedBox(height: 50.0),
                      TempView(snapshot: snapshot),
                      SizedBox(height: 50.0),
                      DetailView(snapshot: snapshot),
                      SizedBox(height: 50.0),
                      FutureBuilder<ForecastList>(
                        future: listObject,
                        builder: (context, listSnapshot) {
                          if (listSnapshot.hasData) {
                            return BottomListView(snapshot: listSnapshot);
                          } else if (listSnapshot.hasError) {
                            return Text('${listSnapshot.error}');
                          } else {
                            return SpinKitDoubleBounce(
                              color: Colors.black,
                              size: 50.0,
                            );
                          }
                        },
                      ),
                    ],
                  );
                } else if (snapshot.hasError) {
                  return Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Text('City not found. Try another name.'),
                  );
                } else {
                  return Center(
                    child: SpinKitDoubleBounce(
                      color: Colors.black,
                      size: 100.0,
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
