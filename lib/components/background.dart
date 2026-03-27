import 'dart:async';

import 'package:astro_wiki/app/app_url.dart';
import 'package:flutter/material.dart';

class Background extends StatefulWidget {
  const Background({super.key});

  @override
  State<Background> createState() => _BackgroundState();
}

class _BackgroundState extends State<Background> {
  double scale = 1.0;
  bool increasing = true;
  Timer? timer;


  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (increasing) {
          scale += 0.01;
        } else {
          scale -= 0.01;
        }
        if (scale >= 1.5) {
          increasing = false;
        } else if (scale <= 1.0) {
          increasing = true;
        }
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: scale,
      duration: Duration(seconds: 1),
      child: Image.asset(AppUrl().buildPathBackground('home_background'), fit: BoxFit.cover, width: double.infinity, height: double.infinity,),
    );
  }
}