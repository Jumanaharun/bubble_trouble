import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {

  final icon; //s9 define Variabe
  final func;

  MyButton({this.icon, this.func});


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: func,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Container(
          color: Colors.white,
          width: 50,
          height: 50,
          child: Center (child: Icon(icon)),
        ),
      ),
    );
  }
}

// s7 stless widget; returns Container of w,h,colors and icon as child
// s8 ClipReact is used to design the icon
// s10 Create constructor to receive the icon
// s11 Wrap with GestureDetector containing a function in onTap, so that buttons can be typed whenever tapped;