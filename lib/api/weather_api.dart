import 'dart:convert';
import 'dart:developer';

import 'package:onbir_stepik/models/forecast_list.dart';
import 'package:onbir_stepik/models/weather_forecast_daily.dart';
import 'package:onbir_stepik/utilities/constants.dart';
import 'package:http/http.dart' as http;

class WeatherApi {
  Future<WeatherForecast> fetchWeatherForecastWithCity({
    required String cityName,
  }) async {
    var data = await _get(Constants.WEATHER_FORECAST_PATH, {'q': cityName});
    return WeatherForecast.fromJson(data);
  }

  Future<ForecastList> fetchForecastList({required String cityName}) async {
    var data = await _get(Constants.WEATHER_LIST_PATH, {'q': cityName});
    return ForecastList.fromJson(data);
  }

  Future<WeatherForecast> fetchWeatherForecastWithLocation({
    required double lat,
    required double lon,
  }) async {
    var data = await _get(Constants.WEATHER_FORECAST_PATH, {
      'lat': lat.toString(),
      'lon': lon.toString(),
    });
    return WeatherForecast.fromJson(data);
  }

  Future<ForecastList> fetchForecastListWithLocation({
    required double lat,
    required double lon,
  }) async {
    var data = await _get(Constants.WEATHER_LIST_PATH, {
      'lat': lat.toString(),
      'lon': lon.toString(),
    });
    return ForecastList.fromJson(data);
  }

  // one shared request for all methods above
  Future<Map<String, dynamic>> _get(
    String path,
    Map<String, String> extraParams,
  ) async {
    var queryParameters = {
      'appid': Constants.WEATHER_APP_ID,
      'units': 'metric',
      ...extraParams,
    };

    var uri = Uri.https(
      Constants.WEATHER_BASE_URL_DOMAIN,
      path,
      queryParameters,
    );

    log('request: ${uri.toString()}');

    var response = await http.get(uri);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Error ${response.statusCode}: ${response.body}');
    }
  }
}
