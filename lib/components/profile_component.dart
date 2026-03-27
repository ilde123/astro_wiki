import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/app_state.dart';
import 'package:astro_wiki/app/auth_service.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/views/achievement_view.dart';
import 'package:astro_wiki/views/profile_view.dart';
import 'package:astro_wiki/views/settings_view.dart';
import 'package:flutter/material.dart';

class ProfileComponent extends StatelessWidget {
  const ProfileComponent({
    super.key,
    required this.state,
    this.readOnly = false
  });

  final AppState state;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: state.color,
          width: 2,
        ),
      ),
      child: IgnorePointer(
        ignoring: readOnly,
        child: GestureDetector(
          onTap: () {
            showMenu(
              context: context,
              color: AppColors.backgroundComponent,
              position: const RelativeRect.fromLTRB(100, 85, 0, 0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              items: [
                PopupMenuItem(
                  value: 'profile',
                  child: Row(
                    children: [
                      Icon(Icons.account_circle_rounded, color: AppColors.light,),
                      Text('Ver perfil', style: TextStyles.lightSmall,),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'achievement',
                  child: Row(
                    children: [
                      Icon(Icons.stars_rounded, color: AppColors.light,),
                      Text('Logros', style: TextStyles.lightSmall,),
                    ],
                  )
                ),
                PopupMenuItem(
                  value: 'settings',
                  child: Row(
                    children: [
                      Icon(Icons.settings, color: AppColors.light,),
                      Text('Configuración', style: TextStyles.lightSmall,),
                    ],
                  )
                ),
                PopupMenuItem(
                  value: 'close_session',
                  onTap: () async {
                    await AuthService.logout();
                    Navigator.pushReplacementNamed(context, "/login");
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.dangerDark,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.dangerLight, width: 3),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.exit_to_app, color: AppColors.dangerLight,),
                        Text('Cerrar Sesión', style: TextStyles.lightSmall,),
                      ],
                    ),
                  )
                ),
              ],
            ).then((value) {
              if (value == 'profile') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfileView()),
                );
              } else if (value == 'achievement') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AchievementView()),
                );
              } else if (value == 'settings') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SettingsView()),
                );
              }
            });
          },
          child: CircleAvatar(
            radius: 24,
            backgroundImage: AssetImage(state.background),
            foregroundImage: AssetImage(state.avatar),
          )
        ),
      ),
    );
  }
}
