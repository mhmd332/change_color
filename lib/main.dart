import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: const ColorChanger(),
      ),
    ),
  );
}

class ColorChanger extends StatefulWidget {
  const ColorChanger({super.key});

  @override
  State<ColorChanger> createState() {
    return ColorChangerState();
  }
}

class ColorChangerState extends State<ColorChanger> {
  int red = 33;
  int green = 5;
  int blue = 109;
  int directionIndex = 1;

  String getDirectionName() {
    if (directionIndex == 1) return "Vertical";
    if (directionIndex == 2) return "Horizontal";
    if (directionIndex == 3) return "Left → Right";
    return "Right → Left";
  }

  Alignment getAlignment() {
    if (directionIndex == 1) return Alignment.topCenter;
    if (directionIndex == 2) return Alignment.centerLeft;
    if (directionIndex == 3) return Alignment.topLeft;
    return Alignment.topRight;
  }

  Alignment getEndAlignment() {
    if (directionIndex == 1) return Alignment.bottomCenter;
    if (directionIndex == 2) return Alignment.centerRight;
    if (directionIndex == 3) return Alignment.bottomRight;
    return Alignment.bottomLeft;
  }

  void changeColor() {
    setState(() {
      red = Random().nextInt(256);
      green = Random().nextInt(256);
      blue = Random().nextInt(256);
    });
  }

  void changeDirection() {
    setState(() {
      directionIndex++;
      if (directionIndex > 4) directionIndex = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, red, green, blue),
            Color.fromARGB(130, red, green, blue),
            Color.fromARGB(255, red, green, blue),
          ],
          begin: getAlignment(),
          end: getEndAlignment(),
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Change Color button
            TextButton(
              onPressed: changeColor,
              child: const Text(
                'Change Color',
                style: TextStyle(color: Colors.white, fontSize: 25),
              ),
            ),

            // RGB values under Change Color
            Text(
              'Red: $red  Green: $green  Blue: $blue',
              style: const TextStyle(color: Colors.white, fontSize: 20),
            ),
            const SizedBox(height: 20),

            // Change Direction button
            TextButton(
              onPressed: changeDirection,
              child: const Text(
                'Change Direction',
                style: TextStyle(color: Colors.white, fontSize: 25),
              ),
            ),

            // Direction text under Change Direction
            Text(
              'Direction: ${getDirectionName()}',
              style: const TextStyle(color: Colors.white, fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
