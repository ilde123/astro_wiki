import 'package:astro_wiki/components/level_indicator_item.dart';
import 'package:flutter/material.dart';

class LevelIndicator extends StatefulWidget {
  const LevelIndicator({super.key, required this.listQuestions});

  final List<bool?> listQuestions;

  @override
  State<LevelIndicator> createState() => _LevelIndicatorState();
}

class _LevelIndicatorState extends State<LevelIndicator> {
  @override
  Widget build(BuildContext context) {
    int nLevels = widget.listQuestions.length;

    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children:
          List.generate(nLevels, (int index) => LevelIndicatorItem(question: widget.listQuestions[index])),
      ),
    );
  }
}