import 'package:astro_wiki/app/app_colors.dart';
import 'package:flutter/material.dart';

class AppButtonStyles {
  static const double borderRadius = 8.0;
  static ButtonStyle levelButton = ButtonStyle(
    backgroundColor: WidgetStateProperty.all(AppColors.accent),
    foregroundColor: WidgetStateProperty.all(AppColors.primaryButton),
    padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),),
    elevation: WidgetStateProperty.all(4.0),
  );

  static ButtonStyle standarButton = ButtonStyle(
    backgroundColor: WidgetStateProperty.all(AppColors.accent),
    foregroundColor: WidgetStateProperty.all(AppColors.primaryButton),
    padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),),
    elevation: WidgetStateProperty.all(4.0),
  );

  static ButtonStyle rectangleButton = ButtonStyle(
    backgroundColor: WidgetStateProperty.all(AppColors.accentSelected),
    foregroundColor: WidgetStateProperty.all(AppColors.secondary),
    shape: WidgetStateProperty.all(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
      )
    )
  );

  static ButtonStyle rectangleSecondButton = ButtonStyle(
    backgroundColor: WidgetStateProperty.all(AppColors.secondary),
    foregroundColor: WidgetStateProperty.all(AppColors.accentSelected),
    shape: WidgetStateProperty.all(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
      )
    )
  );

  static ButtonStyle lightButton = ButtonStyle(
    backgroundColor: WidgetStateProperty.all(AppColors.primaryButton),
    foregroundColor: WidgetStateProperty.all(AppColors.accent),
    padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),),
    elevation: WidgetStateProperty.all(4.0),
  );

  static ButtonStyle circleButton = ButtonStyle(
    backgroundColor: WidgetStateProperty.all(AppColors.primaryButton),
    foregroundColor: WidgetStateProperty.all(AppColors.accent),
    shape: WidgetStateProperty.all(CircleBorder()),
    padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),),
    elevation: WidgetStateProperty.all(4.0),
  );

  static ButtonStyle disabledButton = ButtonStyle(
    backgroundColor: WidgetStateProperty.all(AppColors.disabledButton),
    foregroundColor: WidgetStateProperty.all(AppColors.accent),
    padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),),
    elevation: WidgetStateProperty.all(0.0),
  );
}