import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/components/answer_test_component.dart';
import 'package:astro_wiki/components/next_question_component.dart';
import 'package:astro_wiki/data/model/preguntas_detail_response.dart';
import 'package:astro_wiki/data/model/respuestas_detail_response.dart';
import 'package:flutter/material.dart';

class QuestionTestComponent extends StatefulWidget {
  const QuestionTestComponent({super.key, required this.chapter, required this.currentLevel, required this.listQuestions, required this.onTap, required this.indexQuestion, required this.nextQuestion, required this.listAnswers, required this.colors});

  final int chapter;
  final int currentLevel;
  final List<PreguntasDetailResponse> listQuestions;
  final List<RespuestasDetailResponse> listAnswers;
  final List<Color> colors;
  final int indexQuestion;
  final Function onTap;
  final Function nextQuestion;

  @override
  State<QuestionTestComponent> createState() => _QuestionTestComponentState();
}

class _QuestionTestComponentState extends State<QuestionTestComponent> {
  RespuestasDetailResponse? selectedAnswer;
  int correctAnswers = 0;

  static const double hiddenOffset = -1000;

  double offset = hiddenOffset;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        children: [
          AnswerTestComponent(
            key: ValueKey(widget.indexQuestion),
            currentLevel: widget.currentLevel,
            answers: widget.listAnswers,
            colors: widget.colors,
            onTap: (int indexAnswer) {
              if (selectedAnswer != null) return;

              final answer = widget.listAnswers[indexAnswer];

              setState(() {
                selectedAnswer = answer;

                widget.colors[indexAnswer] = answer.esCorrecta
                    ? AppColors.success
                    : AppColors.danger;
                  
                offset = 0;

                if (answer.esCorrecta) {
                  correctAnswers++;
                }
              });

              widget.onTap(widget.indexQuestion, answer.esCorrecta);
            }
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 350),
            bottom: offset,
            left: 0,
            right: 0,
            child: NextQuestionComponent(
              chapter: widget.chapter,
              currentLevel: widget.currentLevel,
              selectedAnswer: selectedAnswer,
              listQuestions: widget.listQuestions,
              listAnswers: widget.listAnswers,
              indexQuestion: widget.indexQuestion,
              nextQuestion: widget.nextQuestion,
              correctAnswers: correctAnswers,
              onPressed: () {
                setState(() {
                  offset = hiddenOffset;
                  selectedAnswer = null;
                });
              },
            ),
          )
        ],
      ),
    );
  }
}