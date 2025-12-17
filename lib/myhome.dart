import 'package:flutter/material.dart';

class Myhome extends StatelessWidget {
  const Myhome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: myBody());
  }
  
  Widget? myBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'xin chào mọi người',
        style: TextStyle(color: Colors.red, fontSize: 40),
      ),
      Icon(
        Icons.heart_broken,
        color: Colors.red,
        size: 150,
      ),
      Text(
        "chúng tôi là lớp LTDĐ - Nhóm 05",
        style: TextStyle(color: Colors.blue, fontSize: 50),
      ),
    ],
  );
  }
}