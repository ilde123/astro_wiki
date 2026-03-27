import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/components/avatar_selector_item.dart';
import 'package:flutter/material.dart';

class AvatarSelector extends StatelessWidget {
  const AvatarSelector({
    super.key,
    required this.selectedAvatar,
    required this.onAvatarSelected,
    required this.color,
  });

  final String selectedAvatar;
  final void Function(String avatar) onAvatarSelected;
  final Color color;

  static List<String> avatars = [
    AppUrl().buildPathAvatar('avatar-1'),
    AppUrl().buildPathAvatar('avatar-2'),
    AppUrl().buildPathAvatar('avatar-3'),
    AppUrl().buildPathAvatar('avatar-4'),
    AppUrl().buildPathAvatar('avatar-5'),
    AppUrl().buildPathAvatar('avatar-6'),
  ];

  final double width = 100;
  final double height = 120;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.backgroundComponentSelected,
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.8,
            ),
            itemCount: avatars.length,
            itemBuilder: (context, index) {
              final avatar = avatars[index];
      
              return AvatarSelectorItem(
                avatar: avatar,
                width: width,
                height: height,
                isSelected: selectedAvatar == avatar,
                color: color,
                onSelected: onAvatarSelected,
              );
            },
          ),
        ),
      ),
    );
  }
}
