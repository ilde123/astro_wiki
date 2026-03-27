import 'package:astro_wiki/app/app_audio_player.dart';
import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/components/bagde_component.dart';
import 'package:astro_wiki/components/progress_ring.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ButtonLevel extends StatefulWidget {
  const ButtonLevel({
    super.key,
    required this.level,
    required this.onPressed,
    required this.qualification,
    required this.disabled,
    required this.isCurrent
  });

  final String level;
  final VoidCallback onPressed;
  final double? qualification;
  final bool disabled;
  final bool isCurrent;

  @override
  State<ButtonLevel> createState() => _ButtonLevelState();
}

class _ButtonLevelState extends State<ButtonLevel>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  Animation<double>? _scaleAnimation;
  Animation<double>? _rotationAnimation;

  bool get isEnabled => !widget.disabled;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );

    _scaleAnimation = Tween<double>(begin: 1, end: 0.92).animate(
      CurvedAnimation(parent: _controller!, curve: Curves.easeOut),
    );

    _rotationAnimation = Tween<double>(begin: 0, end: 0.08).animate(
      CurvedAnimation(parent: _controller!, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    if (isEnabled) _controller?.forward();
  }

  void _onTapUp(TapUpDetails details) async {
    widget.onPressed();

    if (isEnabled) {
      _controller?.reverse();

      final prefs = await SharedPreferences.getInstance();
      bool soundEffects = prefs.getBool('sound_effects') ?? true;
      final audio = AppAudioPlayer();

      if (soundEffects) {
        audio.playEffect(AppUrl().buildPathAudios('button'));
      }
    }
  }

  void _onTapCancel() {
    if (isEnabled) _controller?.reverse();
  }

  @override
  Widget build(BuildContext context) {
    double progress = (widget.qualification ?? 0) / 3;

    if (_controller == null) {
      return const SizedBox();
    }

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedBuilder(
        animation: _controller!,
        builder: (context, child) {
          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.2)
              ..rotateX(_rotationAnimation?.value ?? 0)
              ..scale(_scaleAnimation?.value ?? 1),
            child: Stack(
              children: [
                ProgressRing(
                  progress: widget.isCurrent ? progress : widget.disabled ? 0 : 1,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: widget.isCurrent
                            ? AppColors.currentLevelButton
                            : widget.disabled
                                ? AppColors.disabledLevelButton
                                : AppColors.enabledLevelButton
                      ),
                      boxShadow: [
                        // Sombra profunda
                        BoxShadow(
                          color: Colors.grey.shade800,
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Center(
                      child: widget.disabled
                          ? Icon(
                            Icons.lock,
                            color: AppColors.light,
                          )
                          : Text(
                              widget.level,
                              style: widget.disabled
                                  ? TextStyles.buttonTextDisabled
                                  : TextStyles.buttonText,
                            )
                    ),
                  ),
                ),
                if (widget.qualification != null)
                BagdeComponent(qualification: widget.qualification!)
              ],
            ),
          );
        },
      ),
    );
  }
}
