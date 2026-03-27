import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/button_styles.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/components/avatar_notifier.dart';
import 'package:astro_wiki/components/button.dart';
import 'package:astro_wiki/data/model/preguntas_detail_response.dart';
import 'package:astro_wiki/data/model/respuestas_detail_response.dart';
import 'package:astro_wiki/data/repository.dart';
import 'package:astro_wiki/views/levels_view.dart';
import 'package:astro_wiki/views/test_view.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NextQuestionComponent extends StatefulWidget {
  const NextQuestionComponent({super.key, required this.chapter, required this.currentLevel, required this.selectedAnswer, required this.listQuestions, required this.listAnswers, required this.indexQuestion, required this.nextQuestion, required this.correctAnswers, required this.onPressed});

  final RespuestasDetailResponse? selectedAnswer;
  final int chapter;
  final int currentLevel;
  final List<PreguntasDetailResponse> listQuestions;
  final List<RespuestasDetailResponse> listAnswers;
  final int indexQuestion;
  final Function nextQuestion;
  final int correctAnswers;
  final Function onPressed;

  @override
  State<NextQuestionComponent> createState() => _FinishedLevelComponentState();
}

class _FinishedLevelComponentState extends State<NextQuestionComponent> {
  final Repository _repository = Repository();

  static const int questionsPerLevel = 8;
  static const int coinsPerCorrect = 25;
  static const int xpPerCorrect = 10;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    bool isLoading = false;

    return Container(
      decoration: BoxDecoration(color: Colors.transparent),
      height: size.height,
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: size.height / 4,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                color: AppColors.light,
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [                                        
                    if (widget.selectedAnswer?.esCorrecta ?? false)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check, color: AppColors.success,),
                          Text('¡Correcto!'),
                        ],
                      )
                    else
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.close, color: AppColors.danger,),
                          Text('Incorrecto', style: TextStyles.titleBlack50,),
                        ],
                      ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Text(widget.listQuestions[widget.indexQuestion].explicacion)
                      )
                    ),
                    const SizedBox(height: 8,),
                    Button(
                      onPressed: () async {
                        if (isLoading) return;
    
                        setState(() {
                          isLoading = true;
                          widget.onPressed();
                        });
    
                        if ((widget.indexQuestion + 1) < questionsPerLevel) {
                          widget.nextQuestion();
                        } else {
                          showModal(context);
                        }
                      },
                      disabled: false,
                      style: ButtonStyles.rounded,
                      size: ButtonStyles.small,
                      color: AppColors.accentSelected,
                      child: Text('Continuar')
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildStar(double stars, int position) {
    if (stars >= position) {
      return const Icon(Icons.star, size: 50, color: AppColors.accentSelected);
    }

    if (stars >= position - 0.5) {
      return const Icon(Icons.star_half, size: 50, color: AppColors.accentSelected);
    }

    return const Icon(Icons.star_border, size: 50, color: AppColors.grey600);
  }

  void showModal(BuildContext context) async {
    int earnedXp = widget.correctAnswers * xpPerCorrect;

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getInt('user_id');

      _repository.fetchNivelUsuarioResponseInfo(widget.chapter.toString(), userId.toString()).then((data) async {

        for (var levelUser in data.result) {
          if (levelUser.nivel == widget.currentLevel) {
            if (levelUser.aciertos == null || widget.correctAnswers > levelUser.aciertos!) {
              String capitulo = widget.chapter.toString();
              String nivel = widget.currentLevel.toString();
              String usuario = userId.toString();
              String aciertos = widget.correctAnswers.toString();

              await _repository.saveNivelUsuarioResponseInfo(capitulo, nivel, usuario, aciertos);
            }
          }
        }
      });

      final user = await _repository.fetchUsuarioResponseInfo(userId.toString());

      int earnedXp = widget.correctAnswers * xpPerCorrect;
      int totalXp = user!.result!.experiencia + earnedXp;

      // Actualizar el AppBar dinámicamente
      appStateNotifier.value =
        appStateNotifier.value.copyWith(experience: totalXp);

      await _repository.saveUserExperience(userId.toString(), totalXp.toString());
    } on Exception catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al guardar datos: $e'),
          backgroundColor: AppColors.danger,
          duration: const Duration(seconds: 2),
        ),
      );
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.backgroundComponent,
      isDismissible: false,
      enableDrag: false,
      builder: (context) {
        double stars = widget.correctAnswers / questionsPerLevel * 3;

        return SafeArea(
          child: PopScope(
            canPop: false,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(32), topRight: Radius.circular(32))
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 64.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text('Nivel Completado', style: TextStyles.light,),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Respuestas', style: TextStyles.light,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(Icons.check_circle, color: AppColors.success,),
                                const SizedBox(width: 20,),
                                Text('${widget.correctAnswers} / $questionsPerLevel', style: TextStyles.light,),
                              ],
                            ),
                          ],
                        ),
                        Divider(color: AppColors.light, height: 5,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Monedas', style: TextStyles.light,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(Icons.monetization_on, color: AppColors.accentSelected,),
                                const SizedBox(width: 20,),
                                Text('${widget.correctAnswers * coinsPerCorrect}', style: TextStyles.light,),
                              ],
                            ),
                          ],
                        ),
                        Divider(color: AppColors.light, height: 5,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Experiencia', style: TextStyles.light,),
                            Row(
                              children: [
                                Icon(Icons.bolt, color: Colors.amber),
                                const SizedBox(width: 10),
                                Text('$earnedXp XP', style: TextStyles.light,),
                              ],
                            ),
                          ],
                        ),
                        Divider(color: AppColors.light, height: 5),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        buildStar(stars, 1),
                        buildStar(stars, 2),
                        buildStar(stars, 3),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Button(
                          onPressed: () async {

                          if (stars >= 1.5) {

                            try {
                              final data = await _repository.fetchNivelSiguienteResponseInfo(
                                widget.chapter.toString(),
                                widget.currentLevel.toString(),
                              );
                              
                              if (!mounted) return;

                              if (data.result.isNotEmpty) {
                                int nextChapter = data.result.first.capitulo;
                                int nextLevel = data.result.first.nivel;

                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => TestView(
                                      key: UniqueKey(),
                                      chapter: nextChapter,
                                      currentLevel: nextLevel,
                                    ),
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('No hay más niveles disponibles'),
                                    backgroundColor: AppColors.danger,
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                              }
                            } on Exception catch (e) {
                              if (!mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('$e'),
                                  backgroundColor: AppColors.danger,
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            }
                          } else {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TestView(
                                  key: UniqueKey(),
                                  chapter: widget.chapter,
                                  currentLevel: widget.currentLevel,
                                ),
                              ),
                            );
                          }
                        },
                          color: AppColors.accentSelected,
                          child: Text(stars >= 1.5 ? 'Siguiente' : 'Repetir')
                        ),
                        Button(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LevelsView(
                                  key: UniqueKey(),
                                  chapter: widget.chapter
                                ),
                              ),
                            );
                          },
                          child: Text('Niveles')
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}