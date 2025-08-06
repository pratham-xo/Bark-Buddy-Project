import 'dart:async';

import 'package:bark_buddy/view/onboarding/onboarding_1.dart';
import 'package:bark_buddy/view/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(Duration(seconds: 6), checkOnboardingStatus);
    super.initState();
  }

   Future<void> checkOnboardingStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool seenOnboarding = prefs.getBool('seen_onboarding') ?? false;

    if (seenOnboarding) {
      Get.off(() => HomePage());
    } else {
      Get.off(() => Onboarding1());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: LottieBuilder.asset('assets/animations/Cute Dog.json'),
      ),
    );
  }
}
