import 'dart:math';

import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var leftDice = 5;
  var rightDice = 3;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'DICEE',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 30,
            ),
          ),
        ),
        backgroundColor: Colors.pink,
      ),
      backgroundColor: Colors.pink,
      body: GestureDetector(
        onTap: () {
          print("Tap");
          var random1 = Random().nextInt(5) + 1;
          var random2 = Random().nextInt(5) + 1;
          print(random1);
          print(random2);
          setState(() {
            leftDice = random1;
            rightDice = random2;
          });
        },
        child: Center(
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image(
                    image: AssetImage('assets/images/Dice${leftDice}.png'),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image(
                    image: AssetImage('assets/images/Dice${rightDice}.png'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
