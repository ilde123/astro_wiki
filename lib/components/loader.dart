import 'package:astro_wiki/app/app_colors.dart';
import 'package:flutter/material.dart';

class Loader extends StatefulWidget {
  const Loader({
    super.key,
  });


  @override
  State<Loader> createState() => _LoaderState();
}

class _LoaderState extends State<Loader> {
  String imageLoader = 'assets/icon/logo.png';
  bool grow = true;

  @override
  void initState() {
    super.initState();

     _animate();
  }

  void _animate() async {
    while (true) {
      await Future.delayed(const Duration(milliseconds: 800));
      if (!mounted) return;
      setState(() => grow = !grow);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.primary,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 50),
            Center(
              child: AnimatedScale(
                scale: grow ? 1 : 1.5,
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeInOut,
                child: Image.asset(
                  imageLoader,
                  width: 200,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}