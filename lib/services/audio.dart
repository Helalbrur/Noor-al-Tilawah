import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';

/// Plays the qari recording assets/audio/<id>.mp3 when it exists,
/// otherwise reads the Arabic text with the phone's synthetic voice.
class Audio {
  static final _player = AudioPlayer();
  static final _tts = FlutterTts();

  /// Returns false when the synthetic voice had to be used.
  static Future<bool> play(String id, String text, {bool tts = true}) async {
    await _player.stop();
    try {
      await _tts.stop();
    } catch (_) {}

    var recorded = true;
    try {
      await rootBundle.load('assets/audio/$id.mp3');
    } catch (_) {
      recorded = false;
    }

    if (recorded) {
      await _player.play(AssetSource('audio/$id.mp3'));
    } else if (tts) {
      await _tts.setLanguage('ar-SA');
      await _tts.setSpeechRate(0.35);
      // Drop Bengali notes such as "(থামলে)" before speaking.
      await _tts.speak(text.replaceAll(RegExp(r'\([^)]*\)'), ''));
    }
    return recorded;
  }
}
