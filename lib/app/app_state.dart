import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/components/avatar_notifier.dart';
import 'package:flutter/material.dart';
import 'package:astro_wiki/app/app_colors.dart';

class AppState {
  final String avatar;
  final Color color;
  final String background;
  final int experience;

  const AppState({
    required this.avatar,
    required this.color,
    required this.background,
    required this.experience,
  });

  void updateExperience(int experience) {
    appStateNotifier.value =
        appStateNotifier.value.copyWith(experience: experience);
  }

  AppState copyWith({
    String? avatar,
    Color? color,
    String? background,
    int? experience,
  }) {
    return AppState(
      avatar: avatar ?? this.avatar,
      color: color ?? this.color,
      background: background ?? this.background,
      experience: experience ?? this.experience,
    );
  }

  static AppState initial() {
    return AppState(
      avatar: AppUrl().buildPathAvatar('avatar-1'),
      color: AppColors.accent,
      background: AppUrl().buildPathBackground('background-1'),
      experience: 0,
    );
  }
}