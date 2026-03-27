import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/app_url.dart';
import 'package:flutter/material.dart';
import 'background_selector_item.dart';

class BackgroundSelector extends StatelessWidget {
  const BackgroundSelector({
    super.key,
    required this.selectedBackground,
    required this.onBackgroundSelected,
  });

  final String selectedBackground;
  final void Function(String asset) onBackgroundSelected;
  final Color selectedColor = AppColors.accent;
  final double width = 100;
  final double height = 120;

  List<String> get backgrounds => [
    AppUrl().buildPathBackground('background-1'),
    AppUrl().buildPathBackground('background-2'),
    AppUrl().buildPathBackground('background-3'),
    AppUrl().buildPathBackground('background-4'),
    AppUrl().buildPathBackground('background-5'),
    AppUrl().buildPathBackground('background-6'),
    AppUrl().buildPathBackground('background-7'),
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
            padding: const EdgeInsets.all(16),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.6,
              ),
              itemCount: backgrounds.length,
              itemBuilder: (context, index) {
                final asset = backgrounds[index];
          
                return BackgroundSelectorItem(
                  width: width,
                  height: height,
                  asset: asset,
                  isSelected: selectedBackground == asset,
                  onSelected: onBackgroundSelected,
                  color: selectedColor,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
