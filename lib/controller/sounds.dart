import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:bark_buddy/model/dog_sounds.dart';

class Api extends GetxController {
  var dogsound = <Dogsounds>[].obs;

  final dio = Dio();

  

  void fetchData() async {
      const url = 'https://appy.trycatchtech.com/v3/dog_translator/all_sound_list';
    var response = await dio.get(
      url,
      options: Options(headers: {'Accept': 'application/json'}),
    );
    String raw = response.data.toString();

    // Cut off everything after the last closing square bracket
    int endIndex = raw.lastIndexOf(']');
    if (endIndex == -1) {
      throw FormatException("No closing bracket found in response");
    }
    String cleanJson = raw.substring(0, endIndex + 1);
    if (response.data != null) {
      dogsound.value = Dogsounds.getDogSounds(jsonDecode(cleanJson));
    } else {
      debugPrint('Error');
    }
  }
}
