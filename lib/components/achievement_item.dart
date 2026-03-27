import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:flutter/material.dart';

class AchievementItem extends StatefulWidget {
  const AchievementItem({
    super.key,
    required this.image,
    required this.name,
    required this.type,
    required this.color,
    this.isLocked = true, // hacemos opcional si está bloqueado
  });

  final String image;
  final String name;
  final String type;
  final Color color;
  final bool isLocked;

  @override
  State<AchievementItem> createState() => _AchievementItemState();
}

class _AchievementItemState extends State<AchievementItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _floatController;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _floatAnimation = Tween<double>(begin: -12, end: 12).animate(
      CurvedAnimation(
        parent: _floatController,
        curve: Curves.easeInOut,
      ),
    );

    _floatController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final displayImage = widget.isLocked ? AppUrl().buildPathAchievement('planets', 'random-planet') : widget.image;

    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          barrierDismissible: true,
          builder: (context) {
            return Dialog(
              backgroundColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AnimatedBuilder(
                    animation: _floatAnimation,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(0, _floatAnimation.value),
                        child: child,
                      );
                    },
                    child: Image.asset(
                      AppUrl().buildPathAchievement(widget.type, widget.image),
                      height: size.height / 2,
                      width: size.width / 2,
                    )
                  ),
                  Container(
                    padding: const EdgeInsets.all(20),
                    height: 220,
                    decoration: BoxDecoration(
                      color: AppColors.backgroundComponent,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.light,)
                    ),
                    child: Container(
                      padding: EdgeInsets.all(8),
                      height: 140,
                      decoration: BoxDecoration(
                        color: AppColors.backgroundComponentSelected,
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child: Column(
                        children: [
                          Text(widget.name, style: TextStyles.light),
                          const Divider(),
                          SizedBox(
                            height: 120,
                            child: SingleChildScrollView(child: Text('Cosmic ipsum cosmic rays Neptune weightlessness big bang theory pole star synodic ionosphere binary star zenith astronomer waxing azimuth meteor shower Pluto celestial coordinates retrograde conjunction translunar parsec red giant star twinkling asteroid Mercury hyperbolic orbit solar system flare umbra density penumbra yellow dwarf perturbation starlight vacuum Lunar mare bolometer Jupiter escape velocity dust comet light-year Van Allen belt Mir crescent moon precession half moon geostationary gravitation Messier object', style: TextStyles.textContainerLevel,))
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          border: Border.all(color: widget.color, width: 5),
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(displayImage),
        ),
      ),
    );
  }
}