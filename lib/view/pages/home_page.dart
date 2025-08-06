import 'package:bark_buddy/view/pages/dog_training.dart';
import 'package:bark_buddy/view/pages/fake_call.dart';
import 'package:bark_buddy/view/pages/language_selection.dart';
import 'package:bark_buddy/view/pages/main_page.dart';
import 'package:bark_buddy/view/pages/translate.dart';
import 'package:bark_buddy/view/pages/whistle.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // final height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: GestureDetector(
              onTap: () {
                Get.to(() => LanguageSelection());
              },
              child: Icon(FontAwesomeIcons.language, size: 30),
            ),
          ),
        ],
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: Text('Bark Buddy'),
        leading: Builder(
          builder: (context) {
            return InkWell(
              onTap: () {
                Scaffold.of(context).openDrawer();
              },
              child: Image.asset('assets/icons/menu (12) 1@1x.png'),
            );
          },
        ),
      ),
      drawer: Drawer(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: GestureDetector(
                onTap: () {
                  Get.to(() => DogTrainingPage());
                },
                child: Image.asset('assets/images/Group 4@1x.png'),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.to(() => MainPage());
                    },
                    child: Image.asset('assets/images/Group 2@1x.png'),
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => Translate());
                    },
                    child: Image.asset('assets/images/Group 3@1x.png'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Image.asset(
                  'assets/images/Group 19@2x.png',
                  fit: BoxFit.fill,
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.to(() => FakeCallPage());
                    },
                    child: Image.asset('assets/images/Group 5@1x.png'),
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => Whistle());
                    },
                    child: Image.asset('assets/images/Group 1@1x.png'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
