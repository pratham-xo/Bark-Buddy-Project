import 'package:bark_buddy/widgets/circular_checkbox.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageSelection extends StatefulWidget {
  const LanguageSelection({super.key});

  @override
  State<LanguageSelection> createState() => _LanguageSelectionState();
}

class _LanguageSelectionState extends State<LanguageSelection> {
  final List<Map<String, String>> flags = [
    {
      'flagIcon': 'assets/icons/united-states.png',
      'title': 'English',
      'code': 'en',
    },
    {'flagIcon': 'assets/icons/india.png', 'title': 'Hindi', 'code': 'hi'},
    {'flagIcon': 'assets/icons/spain.png', 'title': 'Spanish', 'code': 'es'},
    {
      'flagIcon': 'assets/icons/portugese.png',
      'title': 'Portugese',
      'code': 'pt',
    },
    {'flagIcon': 'assets/icons/france.png', 'title': 'French', 'code': 'fr'},
    {
      'flagIcon': 'assets/icons/south-korea.png',
      'title': 'Korean',
      'code': 'ko',
    },
  ];

  int selectedIndex = -1;
  void changeLanguage(String languageCode) {
    Locale newLocale = Locale(languageCode);
    Get.updateLocale(newLocale);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text('Select Language'),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: Stack(
        children: [
          ListView.builder(
            itemCount: flags.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 8.0,
                  horizontal: 8.0,
                ),
                child: Card(
                  color: Colors.white,
                  elevation: 2,
                  child: ListTile(
                    leading: Image.asset(flags[index]['flagIcon'] ?? ''),
                    title: Text(flags[index]['title'] ?? ''),
                    trailing: CircularCheckbox(
                      selected: selectedIndex == index,
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                        changeLanguage(flags[index]['code']!);
                      },
                    ),
                  ),
                ),
              );
            },
          ),
          Positioned(
            height: height * 0.20,
            bottom: height * 0,
            right: 0,
            left: 0,
            child: Image.asset(
              'assets/images/Rectangle 25@1x.png',
              width: width * 0.9,
              fit: BoxFit.fill,
            ),
          ),
        ],
      ),
    );
  }
}
