import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'profile_screen.dart';
import '../constant/my_constant.dart';

class IntroScreen extends StatelessWidget { // เปลี่ยนชื่อเป็น IntroScreen (CamelCase)
  const IntroScreen({super.key}); // เพิ่ม const

  @override
  Widget build(BuildContext context) {
    // ย้าย pages มาไว้ใน build หรือทำให้เป็น field ที่ถูกต้อง
    final List<PageViewModel> pages = [
      PageViewModel(
        title: "Welcome to the App",
        body: "This is an introduction screen.",
        image: Image.asset('lib/image/582112807_1523696488901288_5715629578551472523_n.jpg'), // I ตัวใหญ่
        decoration: const PageDecoration(
          titleTextStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          bodyTextStyle: TextStyle(fontSize: 16),
        ),
      ),
      PageViewModel(
        title: "Welcome to the hamham",
        body: "This is an introduction screen.",
        image: Image.asset('lib/image/G8wzmhpbUAA5AvQ.jpg'), // I ตัวใหญ่
        decoration: const PageDecoration(
          titleTextStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          bodyTextStyle: TextStyle(fontSize: 16),
        ),
      ),
      PageViewModel(
        title: "Welcome to the moo",
        body: "This is an introduction screen.",
        image: Image.asset('lib/image/G-gIRX7bQAMR2kK.jpg'), // I ตัวใหญ่
        decoration: const PageDecoration(
          titleTextStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          bodyTextStyle: TextStyle(fontSize: 16),
        ),
      ),
    ]; // เติม ; ตรงนี้

    // ต้องใช้ IntroductionScreen widget ไม่ใช่ Scaffold
    return IntroductionScreen(
      pages: pages,
      dotsDecorator: const DotsDecorator( // แก้เป็น dotsDecorator (มี s)
        size: Size(10, 10),
        color: Colors.grey,
        activeSize: Size(22, 10),
        activeColor: Colors.blue,
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25)),
          // ย้าย spacing ออกมาจาก RoundedRectangleBorder
        ),
        spacing: EdgeInsets.symmetric(horizontal: 3.0), // แก้ไขวิธีใส่ spacing
      ),
      showSkipButton: true,
      skip: const Text("skip"),
      showNextButton: true,
      next: const Icon(Icons.arrow_forward),
      showBackButton: false, // เลือกอย่างใดอย่างหนึ่งระหว่าง Back หรือ Skip
      done: const Text("done", style: TextStyle(fontWeight: FontWeight.w600)),
      onDone: () {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => ProfileScreen()
            ),
        );
      },
    );
  }
}