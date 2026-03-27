import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/components/achievement_component.dart';
import 'package:astro_wiki/components/app_bar_component.dart';
import 'package:astro_wiki/components/bottom_app_bar_component.dart';
import 'package:flutter/material.dart';

class AchievementView extends StatelessWidget {
  const AchievementView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComponent(),
      backgroundColor: AppColors.background,
      body: AchievementComponent(scrollDirection: Axis.vertical,),
      bottomNavigationBar: BottomAppBarComponent(isHistoryActive: false, isSearchActive: false, isHomeActive: false, isSettingsActive: true, isClassificatioActive: false,),
    );
  }
}