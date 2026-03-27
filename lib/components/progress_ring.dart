import 'package:astro_wiki/app/app_colors.dart';
import 'package:flutter/material.dart';

class ProgressRing extends StatelessWidget {
  const ProgressRing({super.key, required this.progress, required this.child, this.width = 6});

  final double progress;
  final Widget child;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 84,
          height: 84,
          child: CircularProgressIndicator(
            value: progress,
            backgroundColor: AppColors.disabledButton,
            color: progress < 0.33 ? AppColors.dangerDark
                : progress < 0.66
                    ? AppColors.accentSelected
                    : AppColors.accentDark,
            strokeWidth: width,
          ),
        ),
        child,
      ],
    );
  }
}