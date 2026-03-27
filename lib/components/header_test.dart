import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/components/level_indicator.dart';
import 'package:astro_wiki/views/levels_view.dart';
import 'package:flutter/material.dart';

class HeaderTest extends StatefulWidget {
  const HeaderTest({
    super.key,
    required this.chapter,
    required this.listQuestions,
  });

  final int chapter;
  final List<bool?> listQuestions;

  @override
  State<HeaderTest> createState() => _HeaderTestState();
}

class _HeaderTestState extends State<HeaderTest> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LevelsView(key: UniqueKey(), chapter: widget.chapter),
                ),
              );
            },
            child: Icon(Icons.close, color: AppColors.light),
          ),
          Expanded(
            child: LevelIndicator(listQuestions: widget.listQuestions)
          ),
        ],
      ),
    );
  }
}