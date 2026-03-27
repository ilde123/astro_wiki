import 'package:astro_wiki/app/app_audio_player.dart';
import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/app/button_styles.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Button extends StatefulWidget {
  const Button({
    super.key,
    required this.onPressed,
    required this.child,
    this.style = ButtonStyles.rounded,
    this.disabled = false,
    this.size = ButtonStyles.small,
    this.color = AppColors.light,
  });

  final VoidCallback onPressed;
  final Widget child;
  final bool disabled;
  final String style;
  final String size;
  final Color color;

  BoxShape getStyle() {
    if (style == ButtonStyles.circle) {
      return BoxShape.circle;
    } else {
      return BoxShape.rectangle;
    }
  }

  @override
  State<Button> createState() => _ButtonState();
}

class _ButtonState extends State<Button> {
  double width = 90;
  double height = 60;

    @override
    void initState() {
      super.initState();
  
      if (widget.size == ButtonStyles.small) {
        width = 100;
        height = 40;
      } else if (widget.size == ButtonStyles.medium) {
        width = 120;
        height = 50;
      } else {
        width = 120;
        height = 60;
      }
    }
  
  @override
  Widget build(BuildContext context) {
    final shape = widget.getStyle();
    return GestureDetector(
      onTap: widget.disabled ? () {} : () async {
        widget.onPressed();

        final prefs = await SharedPreferences.getInstance();
        bool soundEffects = prefs.getBool('sound_effects') ?? true;
        final audio = AppAudioPlayer();

        if (soundEffects) {
          audio.playEffect(AppUrl().buildPathAudios('button'));
        }
      },
      child: Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          shape: shape,
          borderRadius: shape == BoxShape.rectangle
              ? (widget.style == ButtonStyles.rounded
                  ? BorderRadius.circular(20)
                  : BorderRadius.circular(5))
              : null,
          color: widget.disabled
              ? AppColors.disabledButton
              : widget.color,
        ),
        child: widget.child,
      ),
    );
  }
}