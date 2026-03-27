import 'package:astro_wiki/app/app_audio_player.dart';
import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/app_url.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BottomAppBarItem extends StatefulWidget {
  const BottomAppBarItem({super.key, required this.onPressed, required this.urlImage, required this.isActive});

  final Function onPressed;
  final String urlImage;
  final bool isActive;

  @override
  State<BottomAppBarItem> createState() => _BottomAppBarItemState();
}

class _BottomAppBarItemState extends State<BottomAppBarItem> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.all(2.0),
      child: Container(
        width: size.width / 6.5,
        decoration: BoxDecoration(
          color: widget.isActive ? AppColors.accentSelected : AppColors.accent,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: TextButton(
          onPressed: () async {
            widget.onPressed();
        
            final prefs = await SharedPreferences.getInstance();
            bool soundEffects = prefs.getBool('sound_effects') ?? true;
            final audio = AppAudioPlayer();
        
            if (soundEffects) {
              audio.playEffect(AppUrl().buildPathAudios('button'));
            }
          },
          child: Image(image: AssetImage(widget.urlImage), height: double.infinity),
        ),
      ),
    );
  }
}