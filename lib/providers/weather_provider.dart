import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:weather/weather_conditions.dart';

class WeatherProvider extends ChangeNotifier {
  int tempInFarenheit = 0;
  WeatherCondition condition = WeatherCondition.gloomy;
  bool update = false;

  updateWeather(int newTempFarenheit, WeatherCondition newCondition){
    tempInFarenheit = newTempFarenheit;
    condition = newCondition;
    update = true;
    notifyListeners();
  }

  bool get hasUpdated {
    return update;
  }
}