import 'package:bark_buddy/controller/sounds.dart';
import 'package:bark_buddy/view/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:audioplayers/audioplayers.dart';

class AllSounds extends StatefulWidget {
  const AllSounds({super.key});

  @override
  State<AllSounds> createState() => _AllSoundsState();
}

class _AllSoundsState extends State<AllSounds> {
  final Api cntrl = Get.find();
  final TextEditingController search = TextEditingController();
  final AudioPlayer player2 = AudioPlayer();
  var filteredList = [].obs;

  searchFunc(String query) {
    var result = cntrl.dogsound
        .where((value) => (value.postName??'').toLowerCase().startsWith(query.toLowerCase()))
        .toList();

    filteredList.value = result;
    setState(() {});
  }

  @override
  void initState() {
     ever(cntrl.dogsound, (_) {
    filteredList.value = cntrl.dogsound;
  });
    super.initState();
    cntrl.fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Get.to(() => HomePage());
          },
          child: Image.asset('assets/images/home3@1x.png'),
        ),
        title: const Text(
          'All Sounds',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: TextField(
                  onChanged: (value) => searchFunc(value),
                  controller: search,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search Sound Here',
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: Colors.black, width: 2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: Colors.orange, width: 2),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Obx(() {
                  if (cntrl.dogsound.isEmpty) {
                    return Center(
                      child: SpinKitThreeBounce(color: Colors.orange, size: 30),
                    );
                  }
                  //To arrange the data in grid like structure and gridview.builder is used because it will load data slowly as we scroll
                  return GridView.builder(
                    padding: const EdgeInsets.only(
                      bottom: 70,
                    ), // leave space for bottom image
                    itemCount:filteredList.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: 0.75,
                        ),
                    itemBuilder: (context, index) {
                      final dogList = filteredList[index];
                      return Column(
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundImage: NetworkImage(
                              dogList.postImage ?? '',
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${dogList.postName}',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 18),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(width: 10),
                              GestureDetector(
                                onTap: () async {
                                  try {
                                    await player2.stop();
                                    await player2.play(
                                      UrlSource(dogList.postAudio ?? ''),
                                    );
                                  } catch (e) {
                                    print('Error playing sound: $e');
                                    Get.snackbar(
                                      'Playback Error',
                                      'Could not play this sound.',
                                      backgroundColor: Colors.redAccent,
                                      colorText: Colors.white,
                                    );
                                  }
                                },
                                child: Icon(FontAwesomeIcons.play),
                              ),
                              SizedBox(width: 20),
                              GestureDetector(
                                onTap: () async {
                                  try {
                                    await player2.stop();
                                    await player2.pause();
                                  } catch (e) {
                                    print('Error playing sound: $e');
                                    Get.snackbar(
                                      'Playback Error',
                                      'Could not play this sound.',
                                      backgroundColor: Colors.redAccent,
                                      colorText: Colors.white,
                                    );
                                  }
                                },
                                child: Icon(FontAwesomeIcons.pause),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
