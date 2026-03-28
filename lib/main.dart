import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // 1. Variables for change the value
  int leftDiceNumber = 1;
  int rightDiceNumber = 1;

  //Logic for Dice roll
  void changeDice() {
    setState(() {
      leftDiceNumber = Random().nextInt(6) + 1;
      rightDiceNumber = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(title: Text("Dicee App", style: TextStyle(fontSize: 30, color: Colors.white, fontFamily: 'Pacifico'),),
            backgroundColor: Colors.brown, elevation: 0, centerTitle: true,),
        body: Center(
          child: Row(
            children: [
              Expanded(
                  child: TextButton(onPressed: () {
                    changeDice(); // For Click Logic
                  },
                    child: Image.asset('assets/images/dice$leftDiceNumber.png', color: Colors.purple,)
                  )
              ),
              Expanded(
                  child: TextButton(onPressed: () {
                    changeDice(); // For Click logic
                  },
                    child: Image.asset('assets/images/dice$rightDiceNumber.png', color: Colors.purple,),
                  )
              )
            ],
          ),
        )
      ),

    );
  }
}
