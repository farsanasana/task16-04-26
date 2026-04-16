import 'package:flutter/material.dart';

import 'package:newapp/screens/splash_screen.dart';

import 'package:get/get.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp( // ✅ CHANGE HERE
      debugShowCheckedModeBanner: false,
      title: 'Movie App',
      home: const SplashScreen(),
    );
  }
}