import 'package:flutter/material.dart';

class SpaceNeedleInACircle extends StatelessWidget {
  const SpaceNeedleInACircle({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO(you): return a Widget that shows the spaceneedle.jpeg (in assets) and clips it to be a circle 

    // hint: check out the ClipOval Widget
    return Row (
      mainAxisAlignment: MainAxisAlignment.center,
      children: [ClipOval (
        // clipper: myClipper(),
        child: Semantics(
          label: 'Space Needle',
          
            child: Expanded(
              child: Align(
                child: Image.asset('assets/spaceneedle.jpeg',
                fit: BoxFit.fill,
                height: 400,
                width: 400
                )
              ),
            ),
          ),
        )
      // width: 300.0,
      // height: 300.0,
    ]);
  }
}