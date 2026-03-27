import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/data/model/preguntas_detail_response.dart';
import 'package:flutter/material.dart';

class TitleTestComponent extends StatelessWidget {
  const TitleTestComponent({super.key, required this.chapter, required this.currentLevel, required this.question});

  final int chapter;
  final int currentLevel;
  final PreguntasDetailResponse question;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.light,
        borderRadius: BorderRadius.circular(20)
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(question.pregunta, style: TextStyles.black50, textAlign: TextAlign.justify,)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}