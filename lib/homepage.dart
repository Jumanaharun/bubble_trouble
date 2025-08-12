import 'dart:async';

import 'package:bubble_trouble/missile.dart';
import 'package:bubble_trouble/my_button.dart';
import 'package:bubble_trouble/player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'myball.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

// 35 create enum: list of options we can use; to create directions for the ball
enum direction {Left, Right}

class _HomepageState extends State<Homepage> {

  //player variable
  static double playerA= 0; // 14 instead of hardcoding 0 as the player's pos, we can create a var called playerA, which is 0 initially, but can be changes later to move the character around

  // 22 variables for missile
  double missileX = playerA; // missileX is changed from 0 to player A
  double missileHeight= 10; //25
  bool midshot = false;

  // 29
  double ballX= 0.5;
  double ballY= 1; // 43 start the ball on the ground, so val=1

  // 36 create var for ball dir
  var ballDir = direction.Left;


  // 34 function to start game
  void startGame()
  {
    double time=0;
    double height=0;
    double velocity= 60; // 45

    // 35 set timer to move the ball in time
    Timer.periodic(Duration(milliseconds: 10), (timer)
    {

      // 42 quadratic eq that models a bounce( upside down parabola)
      height= -5 * time * time + 100 * time;

      // 44 if ball reaches ground, reset jump
      if( height<0)
        {
          time=0;
        }


      setState(() {
        // 42 update y-coordinate of ball
        ballY = heightToPosition(height);
      });

      // 37 if ball hits left wall, it moves to right
      if(ballX - 0.005 < -1)
        {
          ballDir= direction.Right;
        }

      // if hits right wall, bounce to left dir
      else if(ballX + 0.005> 1)
        {
          ballDir= direction.Left;
        }

      // 38 if dir of ball is left it moves left else right
      if(ballDir == direction.Left)
        {
          setState(() {
            ballX -=0.005;
          });
        }
      else if(ballDir == direction.Right)
        {
          setState(() {
            ballX +=0.005;
          });
        }

      // 47 check if ball hits player
      if(playerDead())
        {
          timer.cancel(); // cancel timer
          _showDialog();
        }
      // 42 and keep the time going
      time +=0.1;

    });
  }

  void _showDialog()
  {
    showDialog(
        context: context,
        builder: (BuildContext context)
        {
          return AlertDialog(
            backgroundColor: Colors.grey,
            title: Text("You're dead", style: TextStyle(color: Colors.white ),),
          );
        }
    );
  }

  // 40
  double heightToPosition( double height)
  {
    double totalHeight = MediaQuery.of(context).size.height*3/4;
    double pos = 1- 2*(height/totalHeight);
    return pos;
  }

  // 15 functions to move the char left, right
  void moveLeft()
  {
    setState(() {
      // 21 to prevent char going out of the screen after moving too right or left
      if(playerA- 0.1< -1)
        {
          // do nothing
        }
      else{
        playerA -= 0.1;
      }

      // 28 only shoot missile when not in center
      if(!midshot)
        {
          missileX= playerA;
        }


    });

  }

  // 16 func to shoot missile whenever upward_arrow button pressed
  void missile()
  {
    if(midshot==false)
      {
        // 25 timer to fire missile
        Timer.periodic(Duration(milliseconds: 20), (timer)
        {

          // if timers start, midshot = true
          midshot= true;

          setState(() {
            //to move missile upwards, -ve
            missileHeight +=10;
          });
          
          // 26 Prevent missile from going out of the screen
          if( missileHeight> MediaQuery.of(context).size.height*3/4)
          {
            // 27 stop missile when reaches top of screen
            resetMissile();
            timer.cancel();

          }

          // 41 Check if missile hit the ball
          if(ballY > heightToPosition(missileHeight) && (ballX-missileX).abs() < 0.03)
            {
              resetMissile();
              ballX= 5;
              timer.cancel();
            }

        });
      }

  }

  // s27
  void resetMissile()
  {
    missileX= playerA;
    missileHeight= 0;
    midshot=false;
  }


  void moveRight()
  {
    setState(() {
      if(playerA+ 0.1> 1)
      {
        // do nothing
      }
      else{
        playerA += 0.1;
      }
      missileX= playerA;
    });

  }

  // 46 if ball touches player, player dies
  bool playerDead()
  {
    // if pos of ball and character same
    if((ballX-playerA).abs() < 0.05 && ballY> 0.95)
      {
        return true;
      }
    else
      {
        return false;
      }
  }


  @override
  Widget build(BuildContext context) {

    // 20
    return KeyboardListener(
      focusNode: FocusNode(),
      autofocus: true,
      onKeyEvent: (event){

        if(event.logicalKey == LogicalKeyboardKey.arrowLeft)
          {
            moveLeft();
          }
        else if(event.logicalKey == LogicalKeyboardKey.arrowRight)
          {
            moveRight();
          }

        if(event.logicalKey == LogicalKeyboardKey.space)
          {
            missile();
          }
      },
      child: Column(
        children: [
          Expanded(
            flex: 3,
              child: Container(
                color: Colors.deepPurple[200],
      
                //
                child: Center(

                  child: Stack(
                    children: [

                      // 31 Call MyBall function
                      MyBall(ballX: ballX, ballY: ballY),
                      Missile(height: missileHeight, missileX: missileX,),

                      // 19 Var of player A passed
                      Player( playerA: playerA,),

      
                    ],
                  
                  ),
                ),
      
              )),
      
          Expanded(
              child: Container(
                color: Colors.blueGrey,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly ,//buttons spaced evenly,
                  children: [

                    // 33 button to start game
                    MyButton(
                      icon: Icons.play_arrow,
                      func: startGame,
                    ),

                    MyButton(icon: Icons.arrow_back,
                    func: moveLeft,),
      
                    MyButton(icon: Icons.arrow_upward,
                    func: missile,),
      
                    MyButton(icon: Icons.arrow_forward,
                    func: moveRight,)
                
                  ],
                ),
              ))
        ],
      ),
    );
  }
}

// 3 return Column(instead of Scaffold)
// 4 Two expanded widgets inside Column, containing Container

// Expanded widget fill the space occupied by screen; instead of a fixed height
// To fix the size of expanded, use flex= num

// 6 Create a new dart file for button, so that same code is not repeated many times and only function is called
// 9 button passes whatever icon we require (as directions for the char to move around) as parameters
// 12 For first Expanded Container, stack widget is used cux it'll contain many different widgets
// 13 we take a container in the stack, which will be our character

// 17 player.dart file is created and whatever was inside Stack was transferred
// 20 PlayerA can be moved using keyboard buttons, so return by wrapping with KeyboardListener
// 23 create a container for the appearance of the missile in the stack,
// 24 wrap the missile container with another container to set y and x coordinate for the missile

//30 create myball.dart and design it

// 39 if missile hits the ball, ball is popped, to do that we need to check if coordinates of missile is same as coordinates of ball
// 40 Goal : convert height of missile into a coordinate (picture)
// To find total height, use MediaQuery; the first screen is 3-quarter of the entire screen, so MediaQuery is multiplied by 3/4= total_height
// pos = 1- (height/total_height)*2

// 42 ball is moving only in x/y dir i.e, left to right, so to move around and bounce off