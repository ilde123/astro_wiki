import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:flutter/material.dart';

class ConversationComponent extends StatefulWidget {
  const ConversationComponent({
    super.key,
    required this.opacityText,
    required this.animatedDuration,
    required this.indexText,
    required this.textList,
    required this.nextText,
  });

  final double opacityText;
  final int animatedDuration;
  final int indexText;
  final List<String> textList;
  final Function nextText;

  @override
  State<ConversationComponent> createState() => _ConversationComponentState();
}

class _ConversationComponentState extends State<ConversationComponent> {
  bool textReset = true;
  bool textExist = false;

  @override
  Widget build(BuildContext context) {
    AppUrl appUrl = AppUrl();
    Size size = MediaQuery.of(context).size;
    return Positioned(
      bottom: size.height / 6,
      left: size.width / 5,
      child: AnimatedOpacity(
        opacity: widget.opacityText,
        duration: Duration(milliseconds: widget.animatedDuration),
        child: GestureDetector(
          onTap: () {
            widget.nextText();
          },
          child: Container(
            width: size.width / 1.8,
            height: size.height / 4,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(appUrl.buildPathAssets('conversacion')),
                fit: BoxFit.cover,
                alignment: Alignment.center,
              ),
            ),
            child: SizedBox(
              height: size.height / 1.1,
              width: size.width / 1.2,
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
                  child: Scrollbar(
                    child: Text(widget.textList[widget.indexText], style: TextStyles.text, textAlign: TextAlign.justify,)
                  ),
                ),
              ),
            ),
          )
        )
      ),
    );
  }
}