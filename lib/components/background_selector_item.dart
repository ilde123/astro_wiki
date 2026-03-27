import 'package:flutter/material.dart';

class BackgroundSelectorItem extends StatefulWidget {
  const BackgroundSelectorItem({
    super.key,
    required this.asset,
    required this.width,
    required this.height,
    required this.isSelected,
    required this.color,
    required this.onSelected,
  });

  final String asset;
  final double width;
  final double height;
  final bool isSelected;
  final Color color;
  final Function onSelected;

  @override
  State<BackgroundSelectorItem> createState() => _BackgroundSelectorItemState();
}

class _BackgroundSelectorItemState extends State<BackgroundSelectorItem> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => widget.onSelected(widget.asset),
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          border: Border.all(
            color: widget.isSelected ? widget.color : Colors.transparent,
            width: 4,
          ),
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(widget.asset),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}