import 'package:flutter/material.dart';

class ColorSelectorItem extends StatelessWidget {
  const ColorSelectorItem({
    super.key,
    required this.width,
    required this.height,
    required this.color,
    required this.isSelected,
    required this.onSelected,
  });

  final double width;
  final double height;
  final Color color;
  final bool isSelected;
  final void Function(Color color) onSelected;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onSelected(color),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? Colors.white : Colors.transparent,
            width: 4,
          ),
          image: isSelected ? DecorationImage(image: AssetImage('assets/images/check.png'), fit: BoxFit.contain) : null,
        ),
      ),
    );
  }
}
