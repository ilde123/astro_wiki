import 'dart:async';
import 'dart:math' as math;
import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/components/app_bar_component.dart';
import 'package:astro_wiki/components/bottom_app_bar_component.dart';
import 'package:astro_wiki/components/button_chapter.dart';
import 'package:astro_wiki/components/character.dart';
import 'package:astro_wiki/components/container_chapter.dart';
import 'package:astro_wiki/components/conversation_component.dart';
import 'package:astro_wiki/components/loader.dart';
import 'package:astro_wiki/data/model/capitulo_detail_response.dart';
import 'package:astro_wiki/data/model/capitulo_response.dart';
import 'package:astro_wiki/data/repository.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HistoryView extends StatefulWidget {
  const HistoryView({super.key});

  @override
  State<HistoryView> createState() => _HistoryViewState();
}

class _HistoryViewState extends State<HistoryView> {
  final Repository _repository = Repository();
  late Future<CapituloResponse> _capituloFuture = _repository.fetchCapituloResponseInfo('');

  int currentChapter = 0;
  String backgroundImage = AppUrl().buildPathBackground('cosmos');
  String imageCharacter = AppUrl().buildPathCharapter('carl_sagan');

  List<MainAxisAlignment> chapterAlignments = [
    MainAxisAlignment.center,
    MainAxisAlignment.end,
    MainAxisAlignment.center,
    MainAxisAlignment.start,
    MainAxisAlignment.center,
    MainAxisAlignment.end,
  ];
  bool textExist = false;
  bool textReset = true;
  List<double> opacityContainerChapter = [];
  int indexText = 0;
  bool ramdonText = false;
  List<String> textList = [
    'Bienvenido a la sala Cosmos, soy Carl Sagan',
    'Voy a ser tu guía de viaje por el campo de la astronomía',
    'En este modo veremos la evolución de la astronomía a lo largo de la historia',
    'Para continuar pulsa sobre un capítulo',
  ];

  List<String> textRandomList = [
    'Estamos llenando el combustible de la nave...',
    'Llenando los tanques de oxígeno...',
    'Preparando secuencia de lanzamiento...',
    'Mapeando las estrellas...',
    'Recalculando órbita...',
  ];
  int indexRamdonText = 0;
  Timer? timer;
  bool increasing = true;
  int animatedDuration = 300;

  late double positionCharacter;
  late double positionCharacterAux;

  Future<bool> isFirstTime() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('first_time') ?? true;
  }

  Future<void> setNotFirstTime() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('first_time', false);
  }

  Future<void> _initFirstTime() async {
    final firstTime = await isFirstTime();

    if (!mounted) return;

    setState(() {
      textReset = true;
    });

    if (firstTime) {
      await setNotFirstTime();
    }
  }

  @override
  void initState() {
    super.initState();

    indexRamdonText = math.Random().nextInt(textRandomList.length);

    _initFirstTime();
    _initCapitulos();
    _initNivelActual();

  }

  void _initCapitulos() {
    _capituloFuture = _repository.fetchCapituloResponseInfo('').then((data) {
      opacityContainerChapter = List.filled(data.result.length, 0);
      return data;
    });
  }

  void _initNivelActual() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('user_id');
    _repository.fetchNivelMaximoResponseInfo(userId.toString()).then((data) {
      if (!mounted) return;
      setState(() {
        if (data.result.isNotEmpty) {
          currentChapter = data.result.first.capitulo + 1;
        } else {
          currentChapter = 1;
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
    return Scaffold(
      appBar: AppBarComponent(),
      body: body(),
      bottomNavigationBar: BottomAppBarComponent(isHistoryActive: true, isSearchActive: false, isHomeActive: false, isSettingsActive: false, isClassificatioActive: false,),
    );
  }

  Stack body() {
    return Stack(
      children: [
        FutureBuilder<CapituloResponse>(future: _capituloFuture, builder: (context, snapshot) {
          if (snapshot.hasData) {
            ramdonText = false;
            var chapterList = snapshot.data?.result;

            return background(chapterList);
          } else if (snapshot.connectionState == ConnectionState.waiting) {
            ramdonText = true;

            return Loader();
          } else if (snapshot.hasError) {
            return Text("Error: ${snapshot.error}");
          } else {
            return Text("No hay resultados");
          }
        }),
        Character(imageCharacter: imageCharacter, nextText: nextText),
        if (textExist)
        ConversationComponent(
          animatedDuration: animatedDuration,
          opacityText: textExist ? 1 : 0,
          indexText: indexText,
          textList: textList,
          nextText: nextText
        ),
        if (ramdonText)
        ConversationComponent(
          animatedDuration: animatedDuration,
          opacityText: 1,
          indexText: indexRamdonText,
          textList: textRandomList,
          nextText: nextRandomText,
        ),
      ]
    );
  }

  Widget background(List<CapituloDetailResponse>? chapterList) {
    Size size = MediaQuery.of(context).size;

    return SingleChildScrollView(
      reverse: true,
      child: Container(
        width: size.width,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(backgroundImage),
            fit: BoxFit.cover,
            alignment: Alignment.bottomCenter,
            repeat: ImageRepeat.repeatY
          ),
        ),
        child: chapters(chapterList!),
      ),
    );
  }

  Column chapters(List<CapituloDetailResponse> chapterList) {
    final reversedList = chapterList.reversed.toList();

    return Column(
      children: List.generate(reversedList.length, (index) {
        final chapter = reversedList[index];
        final alignment =
            chapterAlignments[index % chapterAlignments.length];
        return Row(
          mainAxisAlignment: alignment,
          children: [
            Column(
              children: [
                ContainerChapter(
                  opacityContainer: opacityContainerChapter,
                  currentChapter: currentChapter,
                  chapter: chapter.capitulo,
                  chapterTitle: chapter.titulo,
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 90,
                  child: ButtonChapter(
                    chapter: chapter.capitulo,
                    disabled: chapter.capitulo >= currentChapter,
                    onPressed: () {
                      setState(() {
                        showDialog(chapter.capitulo);
                      });
                    },
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ],
        );
      }),
    );
  }

  void nextRandomText() {
    if (!textExist) {
      setState(() {
        textExist = true;
      });
      return;
    }

    Future.delayed(Duration(milliseconds: animatedDuration), () {
      if (!mounted) return;

      setState(() {
        indexRamdonText =
            math.Random().nextInt(textRandomList.length);
      });
    });
  }

  void nextText() {
    if (!textExist) {
      setState(() {
        textExist = true;
      });
      return;
    }

    Future.delayed(Duration(milliseconds: animatedDuration), () {
      if (!mounted) return;

      setState(() {
        if (indexText < textList.length - 1) {
          indexText++;
        } else {
          indexText = 0;
          textExist = false;
        }
      });
    });
  }
  
  void showDialog(int index) {
    if (opacityContainerChapter[index] == 1) {
      opacityContainerChapter[index] = 0;
    } else {
      hideAllDialogs();

      opacityContainerChapter[index] = 1;
    }
  }

  void hideAllDialogs() {
    for (var i = 0; i < opacityContainerChapter.length; i++) {
      opacityContainerChapter[i] = 0;
    }
  }
}

