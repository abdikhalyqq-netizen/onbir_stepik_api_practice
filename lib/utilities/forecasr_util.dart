import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Util {
  static String getFormattedDate(DateTime dateTime) {
    return DateFormat('EEE, MMM, d, y').format(dateTime);
  }

  static String getDayName(DateTime dateTime) {
    return DateFormat('EEEE').format(dateTime);
  }

  static Widget getItem(IconData icon, String value, String units) {
    return Column(
      children: <Widget>[
        Icon(icon, size: 28.0, color: Colors.black87),
        SizedBox(height: 8.0),
        Text(value, style: TextStyle(fontSize: 18.0)),
        Text(units, style: TextStyle(fontSize: 14.0)),
      ],
    );
  }
}
