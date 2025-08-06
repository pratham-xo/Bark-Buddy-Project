
import 'package:bark_buddy/view/pages/main_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class FakeOngoingCallScreen extends StatefulWidget {
  final String dogImage;
  final String dogName;

  const FakeOngoingCallScreen({required this.dogImage, required this.dogName});

  @override
  State<FakeOngoingCallScreen> createState() => _FakeOngoingCallScreenState();
}

class _FakeOngoingCallScreenState extends State<FakeOngoingCallScreen> {
 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(widget.dogImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                SizedBox(height: 10),
                Text(
                '00:00',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: Icon(Icons.videocam_off, color: Colors.white),
                      onPressed: () {},
                    ),
                    FloatingActionButton(
                      heroTag: 'end',
                      backgroundColor: Colors.red,
                      child: Icon(Icons.call_end),
                      onPressed: () => Get.to(()=>MainPage()),
                    ),
                    IconButton(
                      icon: Icon(Icons.mic_off, color: Colors.white),
                      onPressed: () {},
                    ),
                  ],
                ),
                SizedBox(height: 20),
              ],
            ),
          )
        ],
      ),
    );
  }
}
