import 'package:bark_buddy/view/onboarding/onboarding_2.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class Onboarding1 extends StatelessWidget {
  const Onboarding1({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    //final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 251, 242, 225),
            ),
          ),
          Image.asset('assets/images/Ellipse 66@1x.png'),
          Positioned(
            top: height * 0.05,
            right: 0,
            left: 0,
            child: Center(
              child: Image.asset('assets/images/Group 1000003715@1x.png'),
            ),
          ),
          Positioned(
            bottom: height * 0.20,
            left: 0,
            right: 0,
            child: Center(child: Image.asset('assets/images/Group 570@1x.png')),
          ),
          Positioned(
            bottom: height * 0.07,
            left: 20,
            right: 20,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  Get.to(()=>Onboarding2());
                },
                child: Image.asset('assets/icons/paw (3) 6@1x.png'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
