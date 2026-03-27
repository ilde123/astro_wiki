import 'package:astro_wiki/app/app_audio_player.dart';
import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/auth_service.dart';
import 'package:astro_wiki/views/home_view.dart';
import 'package:astro_wiki/views/login_view.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AppAudioPlayer().init();

  final token = await AuthService.getToken();
  
  runApp(MainApp(initialRoute: token != null ? "/home" : "/login"));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key, required this.initialRoute});

  final String? initialRoute;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: initialRoute,
      routes: {
        "/login": (context) => LoginView(),
        "/home": (context) => HomeView(),
      },
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: AppColors.background,
      )
    );
  }
}
