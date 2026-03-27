import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:flutter/material.dart';

class BagdeComponent extends StatefulWidget {
  const BagdeComponent({super.key, required this.qualification});

  final double qualification;

  @override
  State<BagdeComponent> createState() => _BagdeComponentState();
}

class _BagdeComponentState extends State<BagdeComponent>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  String getQualificationLetter(double value) {
    if (value >= 3) return "A+";
    if (value >= 2.5) return "A";
    if (value >= 2) return "B";
    if (value >= 1.5) return "D";
    return "F";
  }

  List<Color> getQualificationColor(double value) {
    if (value >= 3) return AppColors.blueLevel;
    if (value >= 2.5) return AppColors.greenLevel;
    if (value >= 2) return AppColors.yellowLevel;
    if (value >= 1.5) return AppColors.orangeLevel;
    return AppColors.redLevel;
  }

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(begin: 0.8, end: 1.3).animate(
      CurvedAnimation(
        parent: _glowController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  bool get isTopQualification => widget.qualification == 3;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 0,
      top: 0,
      child: AnimatedBuilder(
        animation: _glowController,
        builder: (context, child) {
          return Transform.scale(
            scale: isTopQualification ? _glowAnimation.value : 1,
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                gradient: RadialGradient(
                  colors: isTopQualification
                      ? [
                          Colors.yellow.shade300,
                          Colors.orange,
                        ]
                      : getQualificationColor(widget.qualification),
                ),
                boxShadow: isTopQualification
                    ? [
                        BoxShadow(
                          color: Colors.yellow,
                          blurRadius: 12,
                          spreadRadius: 2,
                        )
                      ]
                    : [],
              ),
              child: Center(
                child: Text(
                  getQualificationLetter(widget.qualification),
                  style: TextStyles.light,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}