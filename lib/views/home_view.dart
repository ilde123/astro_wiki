import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/components/app_bar_component.dart';
import 'package:astro_wiki/components/avatar_notifier.dart';
import 'package:astro_wiki/components/background.dart';
import 'package:astro_wiki/components/bottom_app_bar_component.dart';
import 'package:astro_wiki/data/repository.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

  Future<void> setAppStateNotifier() async {
    final prefs = await SharedPreferences.getInstance();
    Repository repository = Repository();
    final userId = prefs.getInt('user_id');

    if (userId != null) {
      final usuarioResponse = await repository.fetchUsuarioResponseInfo(userId.toString());
      final String? avatar = usuarioResponse!.result?.avatar;
      final String background = usuarioResponse.result!.fondo;
      final String colorString = usuarioResponse.result!.color;
      final int experience = usuarioResponse.result!.experiencia;

      if (avatar?.isNotEmpty == true) {
        appStateNotifier.value = appStateNotifier.value.copyWith(avatar: avatar);
      }

      if (background.isNotEmpty) {
        appStateNotifier.value = appStateNotifier.value.copyWith(background: background);
      }

      if (colorString.isNotEmpty) {
        Color color = Color(int.parse(colorString));
        appStateNotifier.value = appStateNotifier.value.copyWith(color: color);
      }

      appStateNotifier.value = appStateNotifier.value.copyWith(experience: experience);
    }
  }

  @override
  void initState() {
    super.initState();

    setAppStateNotifier();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComponent(),
      backgroundColor: AppColors.background,
      body: Background(),
      bottomNavigationBar: BottomAppBarComponent(isHistoryActive: false, isSearchActive: false, isHomeActive: true, isSettingsActive: false, isClassificatioActive: false,),
    );
  }
}