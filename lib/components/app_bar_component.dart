import 'package:astro_wiki/app/app_state.dart';
import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/components/coin_component.dart';
import 'package:astro_wiki/components/experience_component.dart';
import 'package:astro_wiki/components/profile_component.dart';
import 'package:astro_wiki/components/streak_component.dart';
import 'package:flutter/material.dart';
import 'avatar_notifier.dart';
import 'package:astro_wiki/app/app_colors.dart';

class AppBarComponent extends StatefulWidget implements PreferredSizeWidget {
  const AppBarComponent({super.key});

  @override
  State<AppBarComponent> createState() => _AppBarComponentState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _AppBarComponentState extends State<AppBarComponent> {
  AppUrl appUrl = AppUrl();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppState>(
      valueListenable: appStateNotifier,
      builder: (context, state, _) {
        return AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.accent,
          actions: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ExperienceComponent(),
                  StreakComponent(),
                  CoinComponent(),
                  ProfileComponent(state: state,),
                ],
              ),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(4.0),
            child: Container(
              color: AppColors.highlight,
              height: 2.0,
            ),
          ),
        );
      },
    );
  }
}
