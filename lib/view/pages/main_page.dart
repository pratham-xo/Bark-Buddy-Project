import 'package:bark_buddy/controller/sounds.dart';
import 'package:bark_buddy/l10n/app_localizations.dart';
import 'package:bark_buddy/view/pages/all_sounds.dart';
import 'package:bark_buddy/view/pages/dog_training.dart';
import 'package:bark_buddy/view/pages/fake_call.dart';
import 'package:bark_buddy/view/pages/translate.dart';
import 'package:bark_buddy/view/pages/whistle.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _AllSoundsState();
}

class _AllSoundsState extends State<MainPage> {
  final Api cntrl = Get.find();
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    AllSounds(),
    Translate(),
    DogTrainingPage(),
    FakeCallPage(),
    Whistle(),
  ];

  final Gradient bottomColor = LinearGradient(
    colors: [const Color.fromARGB(255, 255, 132, 0), Colors.orange.shade300],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  void initState() {
    super.initState();
    cntrl.fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(gradient: bottomColor),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15.0),
          child: GNav(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            selectedIndex: _selectedIndex,
            onTabChange: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            backgroundColor: Colors.transparent,
            activeColor: Colors.white,
            tabBackgroundColor: Colors.black,
            padding: const EdgeInsets.all(16),
            gap: 8,
            tabs: [
              GButton(
                icon: FontAwesomeIcons.dog,
                text: AppLocalizations.of(context)!.tab1,
                textStyle: TextStyle(fontSize: 14, color: Colors.white,fontWeight: FontWeight.bold),
              ),
              GButton(
                icon: MdiIcons.translate,
                text: AppLocalizations.of(context)!.tab2,
                textStyle: TextStyle(fontSize: 14, color: Colors.white,fontWeight: FontWeight.bold),
              ),
              GButton(
                icon: FontAwesomeIcons.bone,
                text: AppLocalizations.of(context)!.tab3,
                textStyle: TextStyle(fontSize: 14, color: Colors.white,fontWeight: FontWeight.bold),
              ),
              GButton(
                icon: FontAwesomeIcons.video,
                text: AppLocalizations.of(context)!.tab4,
                textStyle: TextStyle(fontSize: 14, color: Colors.white,fontWeight: FontWeight.bold),
              ),
              GButton(
                icon: MdiIcons.whistle,
                text: AppLocalizations.of(context)!.tab5,
                textStyle: TextStyle(fontSize: 14, color: Colors.white,fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
