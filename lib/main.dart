import 'package:flutter/material.dart';
import 'home.dart';
import 'intro.dart';
import 'booking.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Car Wash Delivery',
      debugShowCheckedModeBanner: false,
      home: intro(),
      routes: {
        '/home': (context) => HomePage()
      }
    );
  }
}
