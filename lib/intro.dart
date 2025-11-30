import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class intro extends StatefulWidget{
  const intro ({super.key});

  @override
  State<intro> createState() => _introState();
}
class _introState extends State <intro>{
  @override
  // this method takes to the home page after 2s
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, '/home');
    });
  }
  @override
  Widget build (BuildContext context){
    return Scaffold(
      body: Container(
        width: double.infinity,
        color: Colors.lightBlue,
        child: Column(
          children: [
            Icon(Icons.local_car_wash, size: 105, color: Colors.white,),
            SizedBox(height: 15.0,),
            Text("Car Wash Delivery ",
                style:TextStyle(fontSize: 30.0, color: Colors.white,fontWeight: FontWeight.bold)
              ),
            SizedBox(height: 10.0,),
            Text("Quick - Clean - Delivered" ,
              style: TextStyle(color: Colors.white),)
          ],
        ),
      ),
    );
  }
}