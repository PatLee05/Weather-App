import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather/helpers/weather_checker.dart';
import 'package:weather/providers/weather_provider.dart';
import 'package:weather/views/big_temp.dart';
import 'package:weather/views/space_needle_in_a_circle.dart';
import 'package:weather/views/weather_condition_widget.dart';
import 'package:weather/weather_conditions.dart';
import 'package:http/http.dart' as http;

class LiveWeather extends StatefulWidget {
  const LiveWeather({super.key});
  
  @override
  State<LiveWeather> createState() => _LiveWeatherState();
}

class _LiveWeatherState extends State<LiveWeather> {

  late Timer _weatherCheckerTimer;

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherProvider>(
      builder: (context, weatherProvider, child) {
        if (weatherProvider.hasUpdated) {         
          return Scaffold(
          // backgroundColor: _backgroundColorForCondition(condition),
          backgroundColor: _backgroundColorForCondition(weatherProvider.condition),
          body: SingleChildScrollView(child:
            Center(child: 
              Column(
                children: [
                  Container(height: 16),
                  const Padding(
                    padding:  EdgeInsets.all(16.0)
                  ),
                  const SpaceNeedleInACircle(),
                  BigTemp(weatherProvider.tempInFarenheit),
                  WeatherConditionWidget(weatherProvider.condition),
                ]
              )
            )
          )
        );
        } else {
          return const Stack(
          children: [
            Scaffold(
              body: Text('Weather has not been updated. Please wait...'),
            ),
            
            Center(
              child: CircularProgressIndicator(),
            ),
          ],
          );
        }
      }
    );
  }

  @override
  initState(){
    super.initState();

    final singleUseWeatherProvider = Provider.of<WeatherProvider>(context, listen: false);

    final WeatherChecker checker = WeatherChecker(singleUseWeatherProvider);

    _weatherCheckerTimer = Timer.periodic(const Duration(seconds: 60), (timer) {
      checker.fetchAndUpdateCurrentSeattleWeather();
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _weatherCheckerTimer.cancel();
    super.dispose();
  }

  // SHOULD WE COPY THIS TOO?
  Color _backgroundColorForCondition(WeatherCondition condition){
      // return Color.fromARGB(255, 51, 51, 51);
      switch (condition) {
         case WeatherCondition.gloomy: return Color.fromARGB(255, 177, 177, 185);
         case WeatherCondition.sunny: return Color.fromARGB(255, 255, 238, 128);
         case WeatherCondition.rainy: return Color.fromARGB(255, 198, 229, 240);
      }
  }
}