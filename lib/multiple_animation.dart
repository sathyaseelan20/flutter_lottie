import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class MultiAnimation extends StatefulWidget {
  const MultiAnimation({super.key});

  @override
  State<MultiAnimation> createState() => _MultiAnimationState();
}

class _MultiAnimationState extends State<MultiAnimation>
    with TickerProviderStateMixin {
  late AnimationController animationController1;
  late AnimationController animationController2;

  @override
  void initState() {
    super.initState();
    animationController1 = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );
    animationController2 = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );
    animationController1.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        animationController2.forward(from: 0);
      }
    });
  }

  void runAnimations() {
    animationController1.reset();
    animationController2.reset();

    animationController1.forward();
  }

  @override
  void dispose() {
    super.dispose();
    animationController1.dispose();
    animationController2.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
            runAnimations();
        },
        child: Column(
            children: [
              Lottie.asset(
                'assets/json/Login.json',
                controller: animationController1,
              ),
              Lottie.asset(
                'assets/json/Login.json',
                controller: animationController2,
              )
            ],
        ),
      )
    );
  }
}
