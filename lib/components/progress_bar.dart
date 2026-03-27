import 'package:flutter/material.dart';
import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/text_styles.dart';

class ProgressBar extends StatelessWidget {
  final int current;
  final int max;

  const ProgressBar({
    super.key,
    required this.current,
    required this.max,
  });

  @override
  Widget build(BuildContext context) {
    double progress = current / max;

    return Stack(
      alignment: Alignment.center,
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: progress),
          duration: const Duration(milliseconds: 600),
          curve: Curves.elasticOut,
          builder: (context, value, child) {
            return LinearProgressIndicator(
              value: value,
              minHeight: 12,
              borderRadius: BorderRadius.circular(12),
              backgroundColor: AppColors.light50,
              color: AppColors.success,
            );
          },
        ),
        Text(
          "$current / $max",
          style: TextStyles.text,
        ),
      ],
    );
  }
}