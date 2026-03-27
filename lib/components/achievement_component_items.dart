import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/components/achievement_item.dart';
import 'package:flutter/material.dart';

class AchievementComponentItems extends StatelessWidget {
  const AchievementComponentItems({
    super.key,
    required this.title,
    required this.name,
    required this.images,
    required this.type,
    required this.color,
    required this.textStyle
  });

  final String title;
  final List<String> name;
  final List<String> images;
  final String type;
  final Color color;
  final TextStyle textStyle;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundComponentSelected,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 16,),
                Container(
                  width: 250,
                  height: 60,
                  decoration: BoxDecoration(
                    border: Border.all(color: color, width: 5),
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(20)
                  ),
                  child: Center(child: Text(title, style: textStyle, textAlign: TextAlign.center,),),
                ),
                SizedBox(height: 16,),
                SizedBox(
                  width: size.width / 1.5,
                  height: 250,
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1,
                    ),
                    itemCount: name.length,
                    itemBuilder: (context, index) {
                      return AchievementItem(image: images[index], name: name[index], type: type, color: color);
                    }
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}