import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/button_styles.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/components/button.dart';
import 'package:astro_wiki/data/model/nivel_detail_response.dart';
import 'package:astro_wiki/views/level_view.dart';
import 'package:flutter/material.dart';

class ContainerLevel extends StatelessWidget {
  const ContainerLevel({
    super.key,
    required this.levelIndex,
    required this.levelList,
    required this.currentLevel,
    required this.chapter,
  });

  final int levelIndex;
  final List<NivelDetailResponse> levelList;
  final int currentLevel;
  final int chapter;

  @override
  Widget build(BuildContext context) {
    if (levelIndex >= levelList.length) {
      return const SizedBox.shrink();
    }

    final level = levelList[levelIndex];
    final isEnabled = currentLevel >= levelIndex;
    final size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.all(8),
      child: Container(
        width: size.width / 1.3,
        constraints: BoxConstraints(minHeight: size.height * 0.55),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: isEnabled
                ? AppColors.enabledLevelButton
                : AppColors.disabledLevelButton,
          ),
          borderRadius: BorderRadius.circular(32),
      
          border: Border.all(
            color: AppColors.light50,
            width: 2,
          ),
      
          boxShadow: [
            BoxShadow(
              blurRadius: 25,
              offset: Offset(0, 12),
              color: AppColors.black50,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.light50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('Nivel ${levelIndex + 1}', style: TextStyles.titleContainerLevel),
              ),
      
              const SizedBox(height: 12),
      
              Text(
                level.titulo,
                style: TextStyles.textContainerLevel,
                textAlign: TextAlign.center,
              ),
      
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    level.descripcionNivel,
                    style: TextStyles.textContainerLevel,
                    textAlign: TextAlign.justify,
                  ),
                ),
              ),
      
              const SizedBox(height: 12),
      
              Button(
                onPressed: isEnabled ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LevelView(
                        key: UniqueKey(),
                        chapter: chapter,
                        levelList: levelList,
                        levelIndex: levelIndex,
                        currentLevel: currentLevel,
                      ),
                    ),
                  );
                } : () {},
                disabled: !isEnabled,
                size: ButtonStyles.medium,
                child: isEnabled
                    ? Text('Comenzar', style: TextStyles.primaryButtonText)
                    : Icon(Icons.lock, color: AppColors.light),
              ),
            ],
          ),
        ),
      )
    );
  }
}
