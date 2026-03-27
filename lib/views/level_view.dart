import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/components/parchment_component.dart';
import 'package:astro_wiki/data/model/nivel_detail_response.dart';
import 'package:flutter/material.dart';

class LevelView extends StatefulWidget {
  const LevelView({
    super.key,
    required this.chapter,
    required this.levelList,
    required this.levelIndex,
    required this.currentLevel
  });

  final int chapter;
  final List<NivelDetailResponse> levelList;
  final int levelIndex;
  final int currentLevel;

  @override
  State<LevelView> createState() => _LevelViewState();
}

class _LevelViewState extends State<LevelView> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: size.width,
            height: size.height,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppUrl().buildPathBackground('background_history')),
                fit: BoxFit.cover,
                alignment: Alignment.bottomCenter,
              ),
            ),
          ),
          ParchmentComponent(chapter: widget.chapter, levelList: widget.levelList, currentLevel: widget.currentLevel, levelIndex: widget.levelIndex,),
        ],
      ),
    );
  }
}