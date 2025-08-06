import 'package:bark_buddy/controller/whistle_count.dart';
import 'package:bark_buddy/view/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:audioplayers/audioplayers.dart';

class Whistle extends StatelessWidget {
  Whistle({super.key});
  final AudioPlayer player = AudioPlayer();
  @override
  Widget build(BuildContext context) {
    var cntrl2 = Get.find<WhistleCount>();
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Get.to(() => HomePage());
          },
          child: Image.asset('assets/images/home3@1x.png'),
        ),
        title: Text('Whistle'),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Card(
              elevation: 2,
              child: Container(
                height: height * 0.3,
                width: width / 2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                ),
                child: Obx(
                  () => Center(
                    child: Text(
                      cntrl2.count.toString(),
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 18),
          GestureDetector(
            onTap: () async {
              cntrl2.incrementCount();
              await player.play(AssetSource('audio/whistle_sound.mp3'));
            },
            child: Image.asset('assets/images/Group 22@2x.png'),
          ),
        ],
      ),
    );
  }
}
