import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF362F4F);
  static const secondary = Color(0xC85A23FF);
  static const accent = Color(0x88008CFF);
  static const accentDark = Color(0xFF0061B0);
  static const accentSelected = Color(0xFFFFC400);
  static const highlight = Color(0xFFE3FF30);
  static const primaryButton = Color(0xFFECF6FF);
  static const disabledButton = Color(0xFF888888);
  static const danger = Color(0xFF9C2C28);
  static const dangerLight = Color(0xFFFF5752);
  static const dangerDark = Color(0xFFC30A03);
  static const orange = Color(0xFF9b4a22);
  static const success = Color(0xFF76a347);
  static const successDark = Color(0xFF198754);
  static const info = Color(0xFF3b7790);
  static const purple = Color(0xFF8C1BDC);
  static const light = Color(0xFFE0F1FF);
  static const light50 = Color(0x6FE0F1FF);
  static const grey400 = Color(0xFFBDBDBD);
  static const grey600 = Color(0xFF757575);
  static const black50 = Color(0x87000000);
  static const black25 = Color(0x46000000);

  // Gradients
  static const currentLevelButton = [
    Colors.orangeAccent,
    Colors.deepOrange
  ];
  static const disabledLevelButton = [
    AppColors.grey400,
    AppColors.grey600
  ];
  static const enabledLevelButton = [
    AppColors.accent,
    Color(0xFF003158)
  ];
  static const enabledChapterButton = [
    AppColors.accentSelected,
    Colors.orange
  ];
  static const redLevel = [
    AppColors.danger,
    AppColors.dangerDark
  ];
  static const orangeLevel = [
    AppColors.accentSelected,
    Color(0xFFFF7300)
  ];
  static const yellowLevel = [
    Color(0xFFFFE600),
    AppColors.accentSelected,
  ];
  static const greenLevel = [
    AppColors.success,
    AppColors.successDark,
  ];
  static const blueLevel = [
    Color(0x8700A6FF),
    Color(0xFF0d6efd),
  ];


  // Background
  static const background = Color(0xFF0E0B20);
  static const backgroundComponent = Color(0xFF1D1E33);
  static const backgroundComponentSelected = Color(0xFF4F548B);

}