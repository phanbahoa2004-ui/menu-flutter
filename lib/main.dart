import 'package:flutter/material.dart';

//import 'package:flutter_nhom5/LoginPage.dart';
//import 'package:flutter_nhom5/LoginPage.dart';
//import 'package:flutter_nhom5/CountdowwnTimeScreen.dart';
//import 'package:flutter_nhom5/dangnhap.dart';
//import 'package:flutter_nhom5/change_color.dart';
//import 'package:flutter_nhom5/CounterHome.dart';
//import 'package:flutter_nhom5/myclass.dart';
//import 'package:flutter_nhom5/myweb.dart';
//import 'package:flutter_nhom5/dsclass.dart';
//import 'package:flutter_nhom5/myplace.dart';
//import 'package:flutter_nhom5/myhome.dart';
//import 'package:flutter_nhom5/hotel.dart';

import 'package:flutter_nhom5/screens/home_screen.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Myclass(),
//       );
//   }   
// }

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     title: 'Shop Website',
      theme: ThemeData(
        primarySwatch: Colors.orange, 
        useMaterial3: true
      ),
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}