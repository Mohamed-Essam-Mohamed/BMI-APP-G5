import 'package:bmi/screens/home_screen.dart';
import 'package:bmi/screens/result_screen_bmi.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(BMIApp());
}
int counter = 0;
void incrementCounter() {
  counter++;
  print('Counter: $counter');
}

class BMIApp extends StatelessWidget {
  const BMIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName: (context) => HomeScreen(),
        ResultBmiScreen.routeName: (context) => ResultBmiScreen(),
      },
    );
  }
}
