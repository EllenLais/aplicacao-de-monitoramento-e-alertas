import 'package:audioplayers/audioplayers.dart';

class SoundService {
  static final player = AudioPlayer();

  static Future<void> playAlarm() async {
    await player.play(AssetSource('alerta.mp3')); 
  }

  static Future<void> stopAlarm() async {
    await player.stop();
  }
}
