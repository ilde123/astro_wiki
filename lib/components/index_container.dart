import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:flutter/material.dart';

class IndexContainer extends StatelessWidget {
  const IndexContainer({
    super.key,
    required this.index,
  });

  final String index;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: AppColors.grey600
      ),
      child: Center(
        child: Text(index, style: TextStyles.light,)
      )
    );
  }
}