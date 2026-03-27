import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/components/color_selector_item.dart';
import 'package:flutter/material.dart';

class ColorSelector extends StatelessWidget {
  const ColorSelector({
    super.key,
    required this.selectedColor,
    required this.onColorSelected,
  });

  final Color selectedColor;
  final void Function(Color color) onColorSelected;

  final double width = 80;
  final double height = 80;

  static const List<Color> colors = [
    AppColors.accent,
    AppColors.accentSelected,
    AppColors.danger,
    AppColors.info,
    AppColors.orange,
    AppColors.success,
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.backgroundComponentSelected,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(20)
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.6,
              ),
              itemCount: colors.length,
              itemBuilder: (context, index) {
                final color = colors[index];
                  
                return ColorSelectorItem(
                  width: width,
                  height: height,
                  color: color,
                  isSelected: selectedColor == color,
                  onSelected: onColorSelected,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
