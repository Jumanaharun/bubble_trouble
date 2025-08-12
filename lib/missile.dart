import 'package:flutter/material.dart';

class Missile extends StatelessWidget {

  final missileX;
  final height;

  const Missile({super.key, this.missileX, this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      //s24
      alignment: Alignment(missileX, 1),
      // s23
      child: Container(
        width: 5,
        height: height, // 25
        color: Colors.red,

      ),
    );
  }
}
