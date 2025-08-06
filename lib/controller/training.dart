import 'dart:convert';
import 'package:bark_buddy/model/dog_training.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class Api2 extends GetxController {
  var dogTraining = <DogTraining>[].obs;

  final dio = Dio();

  // @override
  // void onInit() {
  //   fetchTraining();
  //   super.onInit();
  // }

  void fetchTraining() async {
    var response2 = await dio.get(
      'https://appy.trycatchtech.com/v3/dog_translator/trainings_list',
      options: Options(headers: {'Accept': 'application/json'}),
    );

    if (response2.data != null) {
      dogTraining.value = DogTraining.getTrainingData(
        jsonDecode(response2.data),
      );
    } else {
      debugPrint('Error');
    }
  }
}
