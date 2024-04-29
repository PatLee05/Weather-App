import 'package:flutter/material.dart';
import 'package:weather/weather_conditions.dart';

class WeatherConditionWidget extends StatelessWidget {
  const WeatherConditionWidget(this.condition, {super.key });

  final WeatherCondition condition;

  @override
  Widget build(BuildContext context) {
    // TODO(you): Choose an appropriate icon based on condition
    final iconToShow;
    switch (condition) {
      case WeatherCondition.gloomy: iconToShow = Icons.cloud;
      case WeatherCondition.sunny: iconToShow = Icons.sunny;
      case WeatherCondition.rainy: iconToShow = Icons.cloudy_snowing;
    }

    // TODO(you): Generate appropriate text to show based on condition 
    final textToShow;
    switch (condition) {
      case WeatherCondition.gloomy: textToShow = ' Gloomy';
      case WeatherCondition.sunny: textToShow = ' Sunny';
      case WeatherCondition.rainy: textToShow = ' Rainy';
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(iconToShow),
        Text(
          textToShow,
          style: TextStyle(fontSize: 24),
          semanticsLabel: textToShow,
        ),
      ]
    );
    
  }
}