import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/components/body_test.dart';
import 'package:astro_wiki/components/header_test.dart';
import 'package:flutter/material.dart';

class TestView extends StatefulWidget {
  const TestView({super.key, required this.chapter, required this.currentLevel});

  final int chapter;
  final int currentLevel;

  @override
  State<TestView> createState() => _TestViewState();
}

class _TestViewState extends State<TestView> {
  List<bool?> listQuestions = List.filled(8, null);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppUrl().buildPathBackground('background_tests')),
            fit: BoxFit.cover,
          )
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 32.0, left: 16.0, right: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              HeaderTest(chapter: widget.chapter, listQuestions: listQuestions),
              SizedBox(height: 10,),
              Expanded(child: BodyTest(chapter: widget.chapter, currentLevel: widget.currentLevel, onTap: (int index, bool value) {
                setState(() {
                  listQuestions[index] = value;
                  index++;
                });
              })),
            ],
          ),
        ),
      ),
    );
  }
}
