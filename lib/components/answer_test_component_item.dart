import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/components/index_container.dart';
import 'package:astro_wiki/data/model/respuestas_detail_response.dart';
import 'package:flutter/material.dart';

class AnswerTestComponentItem extends StatefulWidget {
  const AnswerTestComponentItem({super.key, required this.answer, required this.color, required this.index});

  final RespuestasDetailResponse answer;
  final int index;
  final Color color;

  @override
  State<AnswerTestComponentItem> createState() => _AnswerTestComponentItemState();
}

class _AnswerTestComponentItemState extends State<AnswerTestComponentItem> {
    List<String> indexs = [
    'A.',
    'B.',
    'C.',
    'D.'
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.grey600,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: IndexContainer(index: indexs[widget.index]),
                ),
                SizedBox(width: 8,),
                Expanded(child: Text(widget.answer.respuesta, style: widget.color == AppColors.light ? TextStyles.black50 : TextStyles.light,)),
              ],
            ),
          ),
        ),
        SizedBox(height: 20,),
      ],
    );
  }
}
