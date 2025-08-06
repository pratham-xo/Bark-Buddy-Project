// controllers/voice_controller.dart
import 'dart:convert';
import 'dart:math';
import 'package:get/get.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:http/http.dart' as http;

class VoiceController extends GetxController {
  var text = 'Tap on the mic to hear the voice'.obs;
  final player = AudioPlayer();

  Future<void> fetchAndPlaySound() async {
    const url = 'https://appy.trycatchtech.com/v3/dog_translator/voice_translator_list';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        if (data.isNotEmpty) {
          final random = data[Random().nextInt(data.length)];
          final soundUrl = random['post_audio'];
          final name = random['post_name'];

          text.value = name;
          await player.stop();
          await player.play(UrlSource(soundUrl));
        } else {
          text.value = 'No sounds available';
        }
      } else {
        text.value = 'Failed to load sound';
      }
    } catch (e) {
      text.value = 'Error occurred: $e';
    }
  }
}
