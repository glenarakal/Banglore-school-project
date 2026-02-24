import 'package:flutter/material.dart';
import 'package:school_career/screens/intro_page.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const CareersApp());
}

class CareersApp extends StatelessWidget {
  const CareersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Careers App',
      theme: ThemeData(primarySwatch: Colors.orange, fontFamily: 'Arial'),
      home: const IntroScreen()
    );
  }
}
