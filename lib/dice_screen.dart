import 'dart:math';

import 'package:flutter/material.dart';

import 'data/dice.dart';



class dicescreen extends StatefulWidget {
  const dicescreen({super.key, required String title,});

  @override
  State<dicescreen> createState() => _dicescreenState();
}

class _dicescreenState extends State<dicescreen> {
  int currentIndex = 0;

  var random = Random();

  void _role (){
    setState(() {
      currentIndex = random.nextInt(dice.length);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.blueGrey[900],

      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('dice', style: TextStyle(color: Colors.white),),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(

              mainAxisAlignment: MainAxisAlignment.center,
              children:[Text(
                    dice[currentIndex]['number'].toString(),
                    style: const TextStyle(
                      fontSize: 45,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                  ),),

                Image.asset(dice[currentIndex]['image'].toString(),width: 80,height: 80,),
                const SizedBox(height: 20),

                ElevatedButton(style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),

                ), onPressed: _role,
                  child: const Text("roll"),

                ),
              ]
          ),
        ),
      ),
    );

  }
}
