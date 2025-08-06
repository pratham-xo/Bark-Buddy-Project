import 'package:bark_buddy/view/pages/home_page.dart';
import 'package:bark_buddy/view/pages/main_page.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TermsOfUse extends StatelessWidget {
  const TermsOfUse({super.key});

  void completeOnboarding() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('seen_onboarding', true);
    Get.off(() => HomePage()); // Navigate to home screen
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    //final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Terms Of Use',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          Container(decoration: BoxDecoration(color: Colors.white)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Image.asset(
              'assets/images/dog_toc.png',
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            bottom: height * 0.17,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  completeOnboarding();
                  Get.to(() => HomePage());
                },
                child: Image.asset('assets/images/Group 25 (1).png'),
              ),
            ),
          ),
          Positioned(
            bottom: height * 0.02,
            left: 0,
            right: 0,
            child: Center(child: Image.asset('assets/images/bottom_toc.png')),
          ),
        ],
      ),
    );
  }
}
