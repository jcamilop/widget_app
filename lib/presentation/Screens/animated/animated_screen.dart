import 'package:flutter/material.dart';
import 'dart:math' show Random;

class AnimatedScreen extends StatefulWidget {

  static const name = 'animated Screen';
  
  const AnimatedScreen({super.key});

  @override
  State<AnimatedScreen> createState() => _AnimatedScreenState();
}

class _AnimatedScreenState extends State<AnimatedScreen> {
  
  
  double width = 50;
  double height = 50;
  Color colors = Colors.blue;
  double borderRadius = 50;

 void changeAnimated(){
  
  final random = Random();

  width = random.nextInt(400) + 50;
  height = random.nextInt(400) + 50;
  borderRadius = random.nextInt(100) + 50;
  colors = Color.fromRGBO(
    random.nextInt(255), //red
    random.nextInt(255), //green
    random.nextInt(255), //blue
    1
    );
    


  setState(() {});
 }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('animatedScreend'),
      ),
      body: Center(
        child: AnimatedContainer(
          duration: Duration(milliseconds: 400),
          curve: Curves.bounceInOut,
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: colors,
            borderRadius: BorderRadius.circular(borderRadius)
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => changeAnimated(),
        child: Icon(Icons.play_arrow_outlined),),
    );
  }
}