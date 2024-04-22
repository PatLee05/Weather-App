import 'package:flutter/material.dart';
import 'package:weather/providers/weather_provider.dart';

class BigTemp extends StatelessWidget {

  // TODO(you): write a constructor (hint: look at the other views in this directory)
  const BigTemp(this.tempInFarenheit, {super.key});
  final int tempInFarenheit;

  @override
  Widget build(BuildContext context) {
    // TODO(you): return a widget or widget tree that shows the temperature in big text

    return Center(
      // mainAxisAlignment: MainAxisAlignment.center,
      child: Text(
        // tempInFarenheit.toString(),
        "${tempInFarenheit} °F",
        style: TextStyle(fontSize: 36,
        fontWeight: FontWeight.bold),
        semanticsLabel: 'Temperature: ${tempInFarenheit} fahrenheit',
      )
    );

  }
}