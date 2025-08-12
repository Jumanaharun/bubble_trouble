import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Player extends StatelessWidget {

  final playerA;


  Player({this.playerA});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment(playerA, 1), // 13 character is on the ground
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Container(
          color: Colors.blue,
          height: 50,
          width: 50,
        ),
      ),
    );
  }
}

// 18 constructor created for playerA
