import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather/providers/weather_provider.dart';
import 'package:weather/views/live_weather.dart';
import './views/current_weather.dart';

void main() {
  runApp(WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    // return MaterialApp(
    //   theme: ThemeData(
    //     primaryColor: Colors.white
    //   ),
    //   home: CurrentWeather()
    // );

    return ChangeNotifierProvider(
      create: (context) => WeatherProvider(),
      child: (WeatherProvider.update ? 
        const MaterialApp(
          home: LiveWeather()
        )
       :
        const Stack(
          children: [
            Scaffold(
              body: Text('Loading...'),
            ),
            
            Center(
              child: CircularProgressIndicator(),
            ),
          ],
      )
    ));
  }
}
