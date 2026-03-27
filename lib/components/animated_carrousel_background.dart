import 'dart:async';
import 'package:flutter/material.dart';

class AnimatedCarouselBackground extends StatefulWidget {
  final List<String> images;

  const AnimatedCarouselBackground({super.key, required this.images});

  @override
  State<AnimatedCarouselBackground> createState() =>
    _AnimatedCarouselBackgroundState();
}

class _AnimatedCarouselBackgroundState
    extends State<AnimatedCarouselBackground>
    with SingleTickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _animationController;
  int _currentPage = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _pageController = PageController();
    _animationController =
        AnimationController(vsync: this, duration: Duration(seconds: 10))
          ..repeat(reverse: true);

    _timer = Timer.periodic(Duration(seconds: 5), (timer) {
      _currentPage++;
      if (_currentPage >= widget.images.length) {
        _currentPage = 0;
      }

      _pageController.animateToPage(
        _currentPage,
        duration: Duration(seconds: 2),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: _pageController,
      itemCount: widget.images.length,
      itemBuilder: (context, index) {
        return AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            final scale = 1.1 + (_animationController.value * 0.1);
            final offset = _animationController.value * 20;

            return Transform.translate(
              offset: Offset(offset, offset),
              child: Transform.scale(
                scale: scale,
                child: child,
              ),
            );
          },
          child: Image.asset(
            widget.images[index],
            fit: BoxFit.contain,
            width: double.infinity,
            height: double.infinity,
          ),
        );
      },
    );
  }
}
