import 'package:bark_buddy/controller/voice_prank.dart';
import 'package:bark_buddy/controller/sounds.dart';
import 'package:bark_buddy/controller/training.dart';
import 'package:bark_buddy/controller/whistle_count.dart';
import 'package:bark_buddy/l10n/app_localizations.dart';
import 'package:bark_buddy/view/pages/main_page.dart';
import 'package:bark_buddy/view/pages/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';

void main() {
  Get.put(Api());
  Get.put(WhistleCount());
  Get.put(Api2());
  Get.put(VoiceController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      supportedLocales: [
        Locale('en'),
        Locale('hi'),
        Locale('es'),
        Locale('fr'),
        Locale('ko'),
        Locale('pt'),
        Locale('ru'),
      ],

      locale: Locale('en'),

      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(255, 255, 249, 237),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:SplashScreen(),
    );
  }
}
