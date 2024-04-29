import 'package:flutter/material.dart';

class BigTemp extends StatelessWidget {

  // TODO(you): write a constructor (hint: look at the other views in this directory)
  const BigTemp(this.tempInFarenheit, {super.key});
  final int tempInFarenheit;

  @override
  Widget build(BuildContext context) {
    // TODO(you): return a widget or widget tree that shows the temperature in big text

    return Center(
      child: Text(
        '${tempInFarenheit} °F',
        style: TextStyle(fontSize: 36,
        fontWeight: FontWeight.bold),
        semanticsLabel: 'Temperature: ${tempInFarenheit} fahrenheit',
      )
    );

  }
}