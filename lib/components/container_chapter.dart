import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/button_styles.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/components/button.dart';
import 'package:astro_wiki/views/levels_view.dart';
import 'package:flutter/material.dart';

class ContainerChapter extends StatefulWidget {
  const ContainerChapter({
    super.key,
    required this.opacityContainer,
    required this.chapter,
    required this.currentChapter,
    required this.chapterTitle,
  });

  final List<double> opacityContainer;
  final int chapter;
  final int currentChapter;
  final String? chapterTitle;

  @override
  State<ContainerChapter> createState() => _ContainerLevelState();
}

class _ContainerLevelState extends State<ContainerChapter> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return AnimatedOpacity(
      opacity: widget.opacityContainer[widget.chapter],
      duration: Duration(milliseconds: 300),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          width: size.width / 1.5,
          height: size.height / 5,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: AppColors.enabledLevelButton
            ),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(
              color: AppColors.light50,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                blurRadius: 25,
                offset: Offset(0, 12),
                color: AppColors.black50,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.light50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('Capítulo ${widget.chapter + 1}', style: TextStyles.titleContainerLevel,)
                ),
              SizedBox(height: 10,),
              Text(widget.chapterTitle ?? '', style: TextStyles.titleContainerLevel,),
              SizedBox(height: 10,),
              Button(
                onPressed: () {
                  if (widget.currentChapter > widget.chapter && widget.opacityContainer[widget.chapter] == 1) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LevelsView(key: UniqueKey(), chapter: widget.chapter,)),
                    );
                  }
                },
                disabled: widget.currentChapter <= widget.chapter,
                style: ButtonStyles.rounded,
                size: ButtonStyles.medium,
                child: Text('Comenzar', style: widget.currentChapter <= widget.chapter ? TextStyles.buttonTextDisabled : TextStyles.primaryButtonText,),
              )
            ],
          )
        ),
      ),
    );
  }
}