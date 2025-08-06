// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bark_buddy/widgets/fake_ongoing.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class FakeIncoming extends StatelessWidget {
  final String image;
  final String name;
  final String profileImage;
  final String profileName;
  final String fakeOnGoingImage;
  const FakeIncoming({
    Key? key,
    required this.image,
    required this.name,
    required this.profileImage,
    required this.profileName,
    required this.fakeOnGoingImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
          ),
        ),
        SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage(profileImage),
                  ),
                  SizedBox(height: 12),
                  Text(
                    profileName,
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      decoration: TextDecoration.none,
                    ),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Incoming Video Call...',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      decoration: TextDecoration.none,
                    ),
                  ),
                 Spacer(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        FloatingActionButton(
                          heroTag: 'decline',
                          backgroundColor: Colors.red,
                          child: Icon(Icons.call_end),
                          onPressed: () => Navigator.pop(context),
                        ),
                        FloatingActionButton(
                          heroTag: 'accept',
                          backgroundColor: Colors.green,
                          child: Icon(Icons.video_call),
                          onPressed: () {
                            Get.to(
                              () => FakeOngoingCallScreen(
                                dogImage: fakeOnGoingImage,
                                dogName: profileName,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
