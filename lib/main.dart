import 'package:flutter/material.dart';
import 'package:lottie_animation/multiple_animation.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lottie',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 22, 165, 98)),
      ),
      debugShowCheckedModeBanner: false,
      home: const MultiAnimation(),
    );
  }
}
