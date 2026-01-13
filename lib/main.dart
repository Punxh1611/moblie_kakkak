import 'package:flutter/material.dart';
import 'screens/profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'screens/home_screen.dart';
import 'screens/intro_screen.dart';
// import 'screens/profile_screen.dart';
// import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Demo',
      home: IntroScreen(), // แก้เป็น IntroScreen() ตามชื่อ Class ใหม่
    );
  }
}