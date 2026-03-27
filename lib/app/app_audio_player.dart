import 'package:audioplayers/audioplayers.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppAudioPlayer {
  static final AppAudioPlayer _instance = AppAudioPlayer._internal();
  factory AppAudioPlayer() => _instance;

  AppAudioPlayer._internal();

  /// PLAYER MUSICA
  final AudioPlayer _musicPlayer = AudioPlayer();

  /// PLAYER EFECTOS
  final AudioPlayer _effectPlayer = AudioPlayer();

  bool _musicEnabled = false;

  double volume = 1;

  bool get isMusicEnabled => _musicEnabled;

  static const _keyMusic = "music_enabled";

  /// INIT APP
  Future<void> init() async {

    final prefs = await SharedPreferences.getInstance();
    _musicEnabled = prefs.getBool(_keyMusic) ?? true;

    await _musicPlayer.setReleaseMode(ReleaseMode.loop);
    await _effectPlayer.setReleaseMode(ReleaseMode.stop);

    if (_musicEnabled) {
      await playMusic();
    }
  }

  /// PLAY MUSIC
  Future<void> playMusic() async {
    await _musicPlayer.play(
      AssetSource('audios/music.mp3'),
      volume: volume,
    );

    _musicEnabled = true;
    await _save();
  }

  /// STOP MUSIC
  Future<void> stopMusic() async {
    await _musicPlayer.stop();
    _musicEnabled = false;
    await _save();
  }

  /// TOGGLE MUSIC
  Future<void> toggleMusic() async {
    if (_musicEnabled) {
      await stopMusic();
    } else {
      await playMusic();
    }
  }

  /// PLAY EFFECT
  Future<void> playEffect(String sound) async {
    await _effectPlayer.stop();

    await _effectPlayer.play(
      AssetSource(sound),
      volume: volume,
    );
  }

  /// SAVE SETTINGS
  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyMusic, _musicEnabled);
  }
}