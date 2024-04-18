import 'package:flutter/material.dart';

class BigTemp extends StatelessWidget {
  final int tempInFarenheit = 36;
  // TODO(you): write a constructor (hint: look at the other views in this directory)
  // const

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
      )
    );

  }
}