import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:flutter/material.dart';

class CoinComponent extends StatelessWidget {
  const CoinComponent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    AppUrl appUrl = AppUrl();

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Image.asset(
            appUrl.buildPathAssets('coin'),
            width: 45,
            height: 45,
          ),
          Text('100', style: TextStyles.light,)
        ],
      ),
    );
  }
}
