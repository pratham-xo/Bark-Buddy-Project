import 'package:get/get.dart';

class WhistleCount extends GetxController {
  var count = 0.obs;

  void incrementCount() {
    count++;
  }
}
