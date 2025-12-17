import 'package:flutter/material.dart';
import 'screens/login_screen.dart';  // Import màn hình login

void main() {
  runApp(const MyApp());  // Chạy app chính
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DummyJSON Login App',  // Tên app
      theme: ThemeData(
        primarySwatch: Colors.blue,  // Theme màu chính
        visualDensity: VisualDensity.adaptivePlatformDensity,  // Tùy chỉnh density cho các nền tảng
      ),
      home: const LoginScreen(),  // Màn hình đầu tiên là Login
    );
  }
}