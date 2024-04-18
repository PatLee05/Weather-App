import 'package:flutter/material.dart';

class LiveWeather extends StatefulWidget {
  const LiveWeather({super.key});
  
  @override
  State<LiveWeather> createState() => _LiveWeatherState();
}

class _LiveWeatherState extends State<LiveWeather> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(child:
        Center(child: 
          Column(
            children: [
              Container(height: 16),
              const Padding(
                padding:  EdgeInsets.all(16.0)
              ),
              // const SpaceNeedleInACircle(),
            ]
          )
        )
      )
    );
  }
}