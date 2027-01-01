import 'dart:developer';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

/// Sounds of the app. A sound that cannot be played never stops the app.
abstract interface class SoundPlayer {
  Future<void> playBackgroundMusic();

  Future<void> playButtonSound();
}

class AssetSoundPlayer implements SoundPlayer {
  // One player for each kind of sound, reused, so that repeated taps do not
  // leave players open.
  late final AudioPlayer _music = AudioPlayer();
  late final AudioPlayer _effects = AudioPlayer();

  @override
  Future<void> playBackgroundMusic() => _guard(() async {
    // Browsers do not let a page play music before the first tap, so the web
    // does not download it.
    if (kIsWeb) return;
    await _music.play(
      AssetSource('music/zelda_theme.mp3'),
      volume: 0.1,
      ctx: AudioContext(
        android: const AudioContextAndroid(
          audioFocus: AndroidAudioFocus.gain,
          audioMode: AndroidAudioMode.normal,
          contentType: AndroidContentType.music,
        ),
      ),
    );
  });

  @override
  Future<void> playButtonSound() => _guard(() async {
    await _effects.stop();
    await _effects.play(AssetSource('music/accetp_sound.mp3'));
  });

  Future<void> _guard(Future<void> Function() play) async {
    try {
      await play();
    } catch (e) {
      log('Could not play the sound', error: e);
    }
  }
}
