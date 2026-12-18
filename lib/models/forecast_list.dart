class ForecastItem {
  int dt;
  double temp;
  String icon;
  String description;

  ForecastItem({
    required this.dt,
    required this.temp,
    required this.icon,
    required this.description,
  });
}

class ForecastList {
  List<ForecastItem> days = [];

  ForecastList.fromJson(Map<String, dynamic> json) {
    for (var item in json['list']) {
      // keep only one time per day: 12:00
      if (item['dt_txt'].toString().contains('12:00:00')) {
        days.add(
          ForecastItem(
            dt: item['dt'],
            temp: (item['main']['temp'] as num).toDouble(),
            icon: item['weather'][0]['icon'],
            description: item['weather'][0]['description'],
          ),
        );
      }
    }
  }
}
