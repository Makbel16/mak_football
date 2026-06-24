import 'package:flame_audio/flame_audio.dart';

class AudioService {
  Future<void> playGoal() => FlameAudio.play('goal.wav');
  Future<void> playWhistle() => FlameAudio.play('whistle.wav');
  Future<void> playMenuTap() => FlameAudio.play('menu_tap.wav');
}
