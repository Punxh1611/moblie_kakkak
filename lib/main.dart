import 'package:flutter/material.dart';
import 'screens/profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'screens/home_screen.dart';
import 'screens/intro_screen.dart';
// import 'screens/profile_screen.dart';
// import 'screens/home_screen.dart';

void main() async { // 1. เติม async ตรงนี้
  // 2. แก้เป็น WidgetsFlutterBinding (มี s)
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  bool seen = prefs.getBool('seen') ?? false; // ถ้าเป็น null ให้เป็น false

  // 3. ส่งค่า seen เข้าไปใน MyApp
  runApp(MyApp(seen: seen));
}

class MyApp extends StatelessWidget {
  final bool seen; // รับค่า seen มาใช้งาน
  const MyApp({super.key, required this.seen});

  @override
  Widget build(BuildContext context) {
    return MaterialApp( // ลบ const ออกจากตรงนี้เพราะมีการเช็คเงื่อนไข
      debugShowCheckedModeBanner: false,
      title: 'Demo',
      // 4. เช็คเงื่อนไขเลือกหน้าแรก
      home: seen ? const ProfileScreen() : const IntroScreen(), 
    );
  }
}