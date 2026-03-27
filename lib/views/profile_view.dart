import 'package:astro_wiki/app/app_button_styles.dart';
import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/app/button_styles.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/components/achievement_component.dart';
import 'package:astro_wiki/components/app_bar_component.dart';
import 'package:astro_wiki/components/avatar_notifier.dart';
import 'package:astro_wiki/components/avatar_selector.dart';
import 'package:astro_wiki/components/background_selector.dart';
import 'package:astro_wiki/components/bottom_app_bar_component.dart';
import 'package:astro_wiki/components/button.dart';
import 'package:astro_wiki/components/color_selector.dart';
import 'package:astro_wiki/data/model/usuario_detail_response.dart';
import 'package:astro_wiki/data/repository.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({
    super.key,
    this.user,
  });

  final UsuarioDetailResponse? user;

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  Color selectedColor = AppColors.accent;

  String selectedBackground = AppUrl().buildPathBackground('backgroung-1');
  String selectedAvatar = AppUrl().buildPathAvatar('avatar-1');

  ButtonStyle primaryButton = AppButtonStyles.rectangleButton;
  ButtonStyle secondaryButton = AppButtonStyles.rectangleSecondButton;

  bool avatarSelected = true;
  bool colorSelected = false;
  bool backgroundSelected = false;

  @override
  void initState() {
    super.initState();

    final state = appStateNotifier.value;

    selectedColor = widget.user == null ? state.color : Color(int.parse(widget.user!.color));
    selectedBackground = widget.user == null ? state.background : widget.user!.fondo;
    selectedAvatar = widget.user == null ? state.avatar : widget.user!.avatar;
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBarComponent(),
      backgroundColor: AppColors.backgroundComponent,
      body: ListView(
        children: [
          SizedBox(height: 8,),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Container(
              width: size.width / 1.1,
              height: size.height / 4.5,
              decoration: BoxDecoration(
                color: AppColors.backgroundComponentSelected,
                borderRadius: BorderRadius.circular(20)
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        children: [
                          Container(
                            width: size.width / 1.5,
                            height: size.height / 5,
                            decoration: BoxDecoration(
                              border: Border.all(color: selectedColor, width: 5),
                              borderRadius: BorderRadius.circular(20),
                              image: DecorationImage(image: AssetImage(selectedBackground), fit: BoxFit.cover),
                            ),
                          ),
                          Container(
                            width: size.width / 1.5,
                            height: size.height / 5,
                            decoration: BoxDecoration(
                              border: Border.all(color: selectedColor, width: 5),
                              borderRadius: BorderRadius.circular(20),
                              image: DecorationImage(image: AssetImage(selectedAvatar), fit: BoxFit.cover),
                            ),
                          ),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
          if (widget.user != null)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                Center(
                  child: Text('Logros', style: TextStyles.light,),
                ),
                SizedBox(height: 8,),
                AchievementComponent(scrollDirection: Axis.horizontal),
              ],
            ),
          ),
          if (widget.user == null)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Button(
                  onPressed: () {
                    setState(() {
                      if (!avatarSelected) {
                        colorSelected = false;
                        avatarSelected = true;
                        backgroundSelected = false;
                      }
                    });
                  },
                  style: ButtonStyles.rectangle,
                  disabled: false,
                  size: ButtonStyles.small,
                  color: avatarSelected ? AppColors.accentSelected : AppColors.secondary,
                  child: Text('Avatar', style: avatarSelected ? TextStyles.primary : TextStyles.secondary,),
                ),
                Button(
                  onPressed: () {
                    setState(() {
                      if (!colorSelected) {
                        colorSelected = true;
                        avatarSelected = false;
                        backgroundSelected = false;
                      }
                    });
                  },
                  style: ButtonStyles.rectangle,
                  disabled: false,
                  size: ButtonStyles.small,
                  color: colorSelected ? AppColors.accentSelected : AppColors.secondary,
                  child: Text('Color', style: colorSelected ? TextStyles.primary : TextStyles.secondary,),
                ),
                Button(
                  onPressed: () {
                    setState(() {
                      if (!backgroundSelected) {
                        colorSelected = false;
                        avatarSelected = false;
                        backgroundSelected = true;
                      }
                    });
                  },
                  style: ButtonStyles.rectangle,
                  disabled: false,
                  size: ButtonStyles.small,
                  color: backgroundSelected ? AppColors.accentSelected : AppColors.secondary,
                  child: Text('Fondo', style: backgroundSelected ? TextStyles.primary : TextStyles.secondary,),
                ),
              ],
            ),
          ),
          if (avatarSelected && widget.user == null)
          AvatarSelector(
            selectedAvatar: selectedAvatar,
            onAvatarSelected: (avatar) async {
              setState(() {
                selectedAvatar = avatar;
              });
              // Actualizar el AppBar dinámicamente
              appStateNotifier.value =
                appStateNotifier.value.copyWith(avatar: avatar);

              // Guardar en API
              Repository repository = Repository();
              final prefs = await SharedPreferences.getInstance();
              final userId = prefs.getInt('user_id');
              try {
                await repository.saveAvatarResponseInfo(userId.toString(), avatar);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Avatar actualizado correctamente'),
                    backgroundColor: AppColors.success,
                    duration: const Duration(seconds: 2),
                  ),
                );
              } on Exception catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Error al guardar el avatar: $e'),
                    backgroundColor: AppColors.danger,
                    duration: const Duration(seconds: 2),
                  ),
                );
              }

            },
            color: selectedColor,
          ),
          if (colorSelected)
          ColorSelector(
            selectedColor: selectedColor,
            onColorSelected: (color) async {
              setState(() {
                selectedColor = color;
              });
              // Actualizar el AppBar dinámicamente
              appStateNotifier.value =
                appStateNotifier.value.copyWith(color: color);

              // Guardar en API
              Repository repository = Repository();
              final prefs = await SharedPreferences.getInstance();
              final userId = prefs.getInt('user_id');

              try {
                await repository.saveColorResponseInfo(userId.toString(), color.toARGB32());

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Color actualizado correctamente'),
                    backgroundColor: AppColors.success,
                    duration: const Duration(seconds: 2),
                  ),
                );
              } on Exception catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Error al guardar el color: $e'),
                    backgroundColor: AppColors.danger,
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
          ),
          if (backgroundSelected)
          BackgroundSelector(
            selectedBackground: selectedBackground,
            onBackgroundSelected: (asset) async {
              setState(() {
                selectedBackground = asset;
              });
              // Actualizar el AppBar dinámicamente
              appStateNotifier.value =
                appStateNotifier.value.copyWith(background: asset);

              Repository repository = Repository();
              final prefs = await SharedPreferences.getInstance();
              final userId = prefs.getInt('user_id');
              try {
                await repository.saveBackgroundResponseInfo(userId.toString(), asset);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Fondo actualizado correctamente'),
                    backgroundColor: AppColors.success,
                    duration: const Duration(seconds: 2),
                  ),
                );
              } on Exception catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Error al guardar el fondo: $e'),
                    backgroundColor: AppColors.danger,
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
          )
        ],
      ),
      bottomNavigationBar: BottomAppBarComponent(isHistoryActive: false, isSearchActive: false, isHomeActive: false, isSettingsActive: true, isClassificatioActive: false,),
    );
  }

  String getAsset(asset) {
    return asset;
  }
}