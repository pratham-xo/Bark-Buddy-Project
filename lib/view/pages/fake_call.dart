import 'package:bark_buddy/view/pages/home_page.dart';
import 'package:bark_buddy/widgets/fake_incoming.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class FakeCallPage extends StatelessWidget {
  List<Map<String, String>> dogImages = [
    {
      "dogImage": "assets/images/white_dog.png",
      'title': 'Husky',
      'fakeIncoming': 'assets/images/Rectangle 35@1x.png',
      'onGoingimage': 'assets/images/image 30@1x.png',
    },

    {
      "dogImage": "assets/images/labrodor.png",
      'fakeIncoming': 'assets/images/Rectangle 35@1x (1).png',
      'title': 'Labrodor',
      'onGoingimage': 'assets/images/image 50@1x.png',
    },
    {
      "dogImage": "assets/images/golden.png",
      'title': 'Golden',
      'fakeIncoming': 'assets/images/Rectangle 35@1x (2).png',
      'onGoingimage': 'assets/images/image 52@1x.png',
    },
    {
      "dogImage": "assets/images/shi tzu.png",
      'title': 'Shi Tzu',
      'fakeIncoming': 'assets/images/Rectangle 35@1x (3).png',
      'onGoingimage': 'assets/images/image 53@1x.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.to(() => HomePage());
          },
          icon: Image.asset('assets/images/home3@1x.png'),
        ),
        title: Text(
          'Fake Call',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: ListView.builder(
        itemCount: dogImages.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              color: Colors.white,
              elevation: 2,
              child: ListTile(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return Center(
                        child: AlertDialog(
                          backgroundColor: Colors.white,
                          title: Center(
                            child: Image.asset(
                              'assets/images/sleeping_dog.png',
                              height: height * 0.10,
                              fit: BoxFit.contain,
                            ),
                          ),
                          actions: [
                            Center(
                              child: Text(
                                'Permission Required',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'This app may not work correctly without the requested permissions. Open the app settings screen to modify app permissions.',
                              style: TextStyle(fontSize: 14),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 18),
                            Center(
                              child: Image.asset(
                                'assets/images/alert_bottom.png',
                                height: 50,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
                leading: Material(
                  elevation: 4,
                  shape: CircleBorder(),
                  child: CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage(
                      dogImages[index]['dogImage'] ?? '',
                    ),
                  ),
                ),
                title: Text(
                  dogImages[index]['title'] ?? '',
                  style: TextStyle(fontWeight: FontWeight.w400),
                ),
                trailing: GestureDetector(
                  onTap: () {
                    Get.to(
                      () => FakeIncoming(
                        fakeOnGoingImage: dogImages[index]['onGoingimage']!,
                        image: dogImages[index]['fakeIncoming']!,
                        name: dogImages[index]['title']!,
                        profileImage: dogImages[index]['dogImage']!,
                        profileName: dogImages[index]['title']!,
                      ),
                    );
                  },
                  child: Icon(FontAwesomeIcons.video, color: Colors.orange),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
