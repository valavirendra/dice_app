import 'package:flutter/material.dart';

import 'dice_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Dice App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const dicescreen(title: 'Dice App'),

    );
  }
}