import 'package:flutter/material.dart';

class AvatarSelectorItem extends StatelessWidget {
  const AvatarSelectorItem({
    super.key,
    required this.avatar,
    required this.width,
    required this.height,
    required this.isSelected,
    required this.color,
    required this.onSelected,
  });

  final String avatar;
  final double width;
  final double height;
  final bool isSelected;
  final Color color;
  final void Function(String avatar) onSelected;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onSelected(avatar),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: 4,
          ),
          image: DecorationImage(
            image: AssetImage(avatar),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
