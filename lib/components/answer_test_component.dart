import 'package:astro_wiki/app/app_audio_player.dart';
import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/components/answer_test_component_item.dart';
import 'package:astro_wiki/data/model/respuestas_detail_response.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AnswerTestComponent extends StatefulWidget {
  const AnswerTestComponent({super.key, required this.currentLevel, required this.answers, required this.onTap, required this.colors});

  final int currentLevel;
  final List<Color> colors;
  final List<RespuestasDetailResponse> answers;
  final Function onTap;

  @override
  State<AnswerTestComponent> createState() => _AnswerTestComponentState();
}

class _AnswerTestComponentState extends State<AnswerTestComponent> {

  RespuestasDetailResponse? selectedAnswer;

  @override
  Widget build(BuildContext context) {
    List<RespuestasDetailResponse> listAnswers = widget.answers;

    return Positioned.fill(
      child: SizedBox.expand(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) {
            return SlideTransition(
              position: Tween(
                begin: const Offset(0.15, 0),
                end: Offset.zero,
              ).animate(animation),
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          child: ListView.builder(
            itemCount: listAnswers.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () async {
                  widget.onTap(index);

                  final prefs = await SharedPreferences.getInstance();
                  bool soundEffects = prefs.getBool('sound_effects') ?? true;
                  final audio = AppAudioPlayer();

                  if (soundEffects) {
                    if (listAnswers[index].esCorrecta) {
                      audio.playEffect(AppUrl().buildPathAudios('correct'));
                    } else {
                      audio.playEffect(AppUrl().buildPathAudios('error'));
                    }
                  }
                },
                child: AnswerTestComponentItem(
                  answer: listAnswers[index],
                  index: index,
                  color: widget.colors[index],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}