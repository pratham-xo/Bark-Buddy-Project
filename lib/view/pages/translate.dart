import 'package:bark_buddy/controller/voice_prank.dart';
import 'package:bark_buddy/view/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Translate extends StatelessWidget {
  const Translate({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
     final voiceController = Get.find<VoiceController>();
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Get.to(() => HomePage());
          },
          child: Image.asset('assets/images/home3@1x.png'),
        ),
        title: Text(
          'Dog Voice Prank',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: Column(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              height: height*0.15,
              width: width/1.2,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset('assets/images/translate.png',height: height*0.10,),
                  Image.asset('assets/images/Group 24@1x.png'),
                  Image.asset('assets/images/translate1.png',height: height*0.10,)               
                ],
              ),
            ),
          ),
          SizedBox(height: 12,),
          Container(
            height: height*0.3,
            width: width/1.2,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: const Color.fromARGB(255, 228, 197, 139)
            ),
            child: Obx(
              () =>  Center(child: Text(voiceController.text.value,style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),))),
          ),
          SizedBox(height: 20,),
           GestureDetector(
            onTap: () => voiceController.fetchAndPlaySound(),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Colors.orange, Colors.deepOrange],
                ),
              ),
              child: const Icon(Icons.voice_chat, size: 36, color: Colors.white),
            ),
          )
        ],
      )
    );
  }
}
