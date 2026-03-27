import 'package:astro_wiki/app/app_colors.dart';
import 'package:flutter/material.dart';

class LevelIndicatorItem extends StatefulWidget {
  const LevelIndicatorItem({super.key, required this.question});

  final bool? question;

  @override
  State<LevelIndicatorItem> createState() => _LevelIndicatorItemState();
}

class _LevelIndicatorItemState extends State<LevelIndicatorItem> {
  @override
  Widget build(BuildContext context) {
    late Color color;

    setState(() {
      if (widget.question ?? false) {
        color = AppColors.success;
      } else if (widget.question == null) {
        color = AppColors.grey600;
      } else {
        color = AppColors.danger;
      }
    });

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: Container(
        width: 16,
        height: 16,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.light),
        ),
      ),
    );
  }
}