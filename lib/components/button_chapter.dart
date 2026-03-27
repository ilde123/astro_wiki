import 'package:astro_wiki/app/app_audio_player.dart';
import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/components/progress_ring.dart';
import 'package:astro_wiki/data/repository.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ButtonChapter extends StatefulWidget {
  const ButtonChapter({super.key, required this.chapter, required this.onPressed, required this.disabled});

  final int chapter;
  final Function onPressed;
  final bool disabled;

  @override
  State<ButtonChapter> createState() => _ButtonLevelState();
}

class _ButtonLevelState extends State<ButtonChapter> {
  final Repository _repository = Repository();
  List<int> nLevels = [];
  int currentLevel = 0;

  @override
  void initState() {
    _initNiveles();
    super.initState();
  }

  void _initNiveles() {
    _repository.fetchNivelResponseInfo(widget.chapter.toString()).then((data) {
      nLevels.addAll(data.result.map((e) => e.nivel));
      _initNivelActual();

      return data;
    });
  }

  void _initNivelActual() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('user_id');

    _repository.fetchNivelMaximoResponseInfo(userId.toString()).then((data) {
      final chapter = data.result.first.capitulo;

      currentLevel = (chapter == widget.chapter) ? data.result.first.nivel : chapter > widget.chapter ? nLevels.length : 0;

      if (!mounted) return;
      setState(() {});
    });
  }

  String _toRoman(int number) {
    if (number <= 0) return '';

    final romanMap = {
      1000: 'M',
      900: 'CM',
      500: 'D',
      400: 'CD',
      100: 'C',
      90: 'XC',
      50: 'L',
      40: 'XL',
      10: 'X',
      9: 'IX',
      5: 'V',
      4: 'IV',
      1: 'I',
    };

    String result = '';

    romanMap.forEach((value, symbol) {
      while (number >= value) {
        result += symbol;
        number -= value;
      }
    });

    return result;
  }

  @override
  Widget build(BuildContext context) {
    return ProgressRing(
      progress: nLevels.isNotEmpty ? (currentLevel / nLevels.length) : 0,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: widget.disabled
              ? LinearGradient(
                  colors: AppColors.disabledLevelButton,
                )
              : LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: AppColors.enabledChapterButton,
                ),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(0, 4),
            )
          ],
        ),
        child: Material(
          color: Colors.transparent,
          shape: CircleBorder(),
          child: InkWell(
            customBorder: CircleBorder(),
            onTap: widget.disabled ? null : () async {
              widget.onPressed();

              final prefs = await SharedPreferences.getInstance();
              bool soundEffects = prefs.getBool('sound_effects') ?? true;
              final audio = AppAudioPlayer();

              if (soundEffects) {
                audio.playEffect(AppUrl().buildPathAudios('button'));
              }
            },
            child: SizedBox(
              width: 60,
              height: 60,
              child: Center(
                child: Text(
                  _toRoman(widget.chapter + 1),
                  style: widget.disabled
                      ? TextStyles.buttonTextDisabled
                      : TextStyles.buttonText,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}