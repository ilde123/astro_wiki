import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/components/question_test_component.dart';
import 'package:astro_wiki/components/title_test_component.dart';
import 'package:astro_wiki/data/model/preguntas_detail_response.dart';
import 'package:astro_wiki/data/model/respuestas_detail_response.dart';
import 'package:astro_wiki/data/repository.dart';
import 'package:flutter/material.dart';

class BodyTest extends StatefulWidget {
  const BodyTest({super.key, required this.chapter, required this.currentLevel, required this.onTap});

  final int chapter;
  final int currentLevel;
  final Function onTap;

  @override
  State<BodyTest> createState() => _BodyTestState();
}

class _BodyTestState extends State<BodyTest> {
  final Repository _repository = Repository();

  late List<PreguntasDetailResponse> listQuestions;
  late List<RespuestasDetailResponse> listAnswers;

  late List<Color> colors;

  int indexQuestion = 0;

  double offset = -1000;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final preguntas = await _repository
          .fetchPreguntasResponseInfo(widget.chapter.toString(), widget.currentLevel.toString());

      listQuestions = preguntas.result;
      listQuestions.shuffle();

      await _loadRespuestas();

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al cargar datos: $e'),
          backgroundColor: AppColors.danger,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _loadRespuestas() async {
    final respuestas = await _repository
        .fetchRespuestasResponseInfo(
            listQuestions[indexQuestion].id.toString());

    setState(() {
      listAnswers = respuestas.result;
      listAnswers.shuffle();

      colors = List.filled(listAnswers.length, AppColors.light);
    });
  }

  void nextQuestion() async {
    setState(() {
      indexQuestion++;
    });

    await _loadRespuestas();
  }

  @override
  Widget build(BuildContext context) {

    if (isLoading) {
      return Center(child: CircularProgressIndicator());
    } else {
      return Column(
        children: [
          TitleTestComponent(
            chapter: widget.chapter,
            currentLevel: widget.currentLevel,
            question: listQuestions[indexQuestion],
          ),
          QuestionTestComponent(
            chapter: widget.chapter,
            currentLevel: widget.currentLevel,
            listQuestions: listQuestions,
            listAnswers: listAnswers,
            colors: colors,
            indexQuestion: indexQuestion,
            onTap: widget.onTap,
            nextQuestion: nextQuestion,
          )
        ],
      );
    }
  }
}