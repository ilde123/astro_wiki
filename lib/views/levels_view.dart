import 'dart:async';
import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/button_styles.dart';
import 'package:astro_wiki/components/app_bar_component.dart';
import 'package:astro_wiki/components/bottom_app_bar_component.dart';
import 'package:astro_wiki/components/button.dart';
import 'package:astro_wiki/components/button_level.dart';
import 'package:astro_wiki/components/character.dart';
import 'package:astro_wiki/components/container_level.dart';
import 'package:astro_wiki/components/conversation_component.dart';
import 'package:astro_wiki/components/loader.dart';
import 'package:astro_wiki/data/model/conversacion_response.dart';
import 'package:astro_wiki/data/model/nivel_detail_response.dart';
import 'package:astro_wiki/data/model/nivel_response.dart';
import 'package:astro_wiki/data/model/nivel_usuario_detail_response.dart';
import 'package:astro_wiki/data/model/nivel_usuario_response.dart';
import 'package:astro_wiki/data/repository.dart';
import 'package:astro_wiki/views/history_view.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LevelsView extends StatefulWidget {
  const LevelsView({
    super.key,
    required this.chapter, 
  });

  final int chapter;

  @override
  State<LevelsView> createState() => _Levelstate();
}

class _Levelstate extends State<LevelsView> with TickerProviderStateMixin {
  final Repository _repository = Repository();
  late Future<NivelResponse> _nivelFuture;
  late Future<ConversacionResponse> _conversacionFuture;
  late Future<NivelUsuarioResponse> _nivelUsuarioFuture;

  String backgroundImage = '';
  String imageCharacter = '';
  List<NivelDetailResponse> levelList = [];
  List<NivelUsuarioDetailResponse?> levelUserList = [];
  int currentLevel = 0;

  bool backgroundLoad = false;
  bool textExist = false;
  bool textReset = true;
  int animatedDuration = 300;
  int indexText = 0;
  List<String> textList = [];
  int? openedLevel;

  late AnimationController _controller;

  late AnimationController _floatController;

  @override
  void initState() {
    super.initState();

    _animate();

    _initFondoCapitulo();
    _initPersonaje();
    _initConversacion();
    _initNiveles();
  }

  void _initConversacion() {
    _conversacionFuture = _repository
        .fetchConversacionResponseInfo(widget.chapter.toString())
        .then((data) {
          
      textList = data.result.map((c) => c.texto).toList();

      if (!mounted) return data;

      setState(() {});
      return data;
    });
  }

  void _initNivelActual() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('user_id');

    final data = await _repository.fetchNivelMaximoResponseInfo(userId.toString());

    final levelChapter = data.result
        .where((e) => e.capitulo == widget.chapter)
        .toList();

    if (levelChapter.isNotEmpty) {
      currentLevel = levelChapter.first.nivel;
    } else {
      currentLevel = 0;
    }

    if (!mounted) return;
    setState(() {});
  }

  void _initPersonaje() {
    _repository.fetchPersonajeResponseInfo('').then((data) {
      final character = data.result.firstWhere((c) => c.capitulo == widget.chapter);
      imageCharacter = character.urlImg;
      if (!mounted) return;
      setState(() {});
    });
  }

  void _initFondoCapitulo() {
    _repository.fetchFondoCapituloResponseInfo('').then((data) {
      backgroundImage = data.result.firstWhere((b) => b.capitulo == widget.chapter).urlImg;
      if (!mounted) return;
      setState(() {});
    });
  }

  void _initNiveles() {
    _nivelFuture = _repository.fetchNivelResponseInfo(widget.chapter.toString()).then((data) {

      levelList.clear();

      for (var level in data.result) {
        levelList.add(level);
      }

      _initNivelUsuario();
      _initNivelActual();
      if (!mounted) return data;
      setState(() {});
      return data;
    });
  }

  void _initNivelUsuario() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('user_id');

    _nivelUsuarioFuture = _repository
        .fetchNivelUsuarioResponseInfo(widget.chapter.toString(), userId.toString())
        .then((data) {

      final userMap = {
        for (var u in data.result) u.nivel: u
      };

      levelUserList = levelList
          .map((nivel) => userMap[nivel.nivel])
          .toList();

      if (mounted) {
        setState(() {});
      }

      return data;
    });
  }

  void _animate() async {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _controller.repeat(reverse: true);

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    Tween<double>(begin: -12, end: 12).animate(
      CurvedAnimation(
        parent: _floatController,
        curve: Curves.easeInOut,
      ),
    );

    _floatController.repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComponent(),
      body: body(),
      bottomNavigationBar: BottomAppBarComponent(
        isHistoryActive: true,
        isSearchActive: false,
        isHomeActive: false,
        isSettingsActive: false,
        isClassificatioActive: false,
      ),
    );
  }

  Widget body() {
    Size size = MediaQuery.of(context).size;

    return Stack(
      children: [
        FutureBuilder<NivelResponse>(
          future: _nivelFuture,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              backgroundLoad = true;
              return background();
            } else if (snapshot.connectionState == ConnectionState.waiting) {
              return SizedBox(
                height: size.height,
                child: Loader(),
              );
            } else if (snapshot.hasError) {
              return Text("Error: ${snapshot.error}");
            } else {
              return const Text("No hay resultados");
            }
          },
        ),
        buttonBack(),
        if (backgroundLoad)
          Character(
            imageCharacter: imageCharacter,
            nextText: nextText,
          ),

        FutureBuilder(
          future: _conversacionFuture,
          builder: (context, snapshot) {
            if (snapshot.hasData && textExist) {
              return ConversationComponent(
                animatedDuration: animatedDuration,
                opacityText: 1,
                indexText: indexText,
                textList: textList,
                nextText: nextText,
              );
            } else if (snapshot.connectionState == ConnectionState.waiting) {
              return SizedBox(
                height: size.height,
                child: Loader(),
              );
            } else if (snapshot.hasError) {
              return Text("Error: ${snapshot.error}");
            } else {
              return const Text("");
            }
        }),
      ],
    );
  }

  Positioned buttonBack() {
    return Positioned(
      top: 40,
      left: 0,
      child: Button(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => HistoryView()),
          );
        },
        disabled: false,
        style: ButtonStyles.circle,
        size: ButtonStyles.large,
        child: const Icon(Icons.arrow_back, color: AppColors.accent,),
      ),
    );
  }

  Widget background() {
    Size size = MediaQuery.of(context).size;

    return ListView(
      reverse: true,
      children: [
        Container(
          width: size.width,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(backgroundImage),
              fit: BoxFit.cover,
              alignment: Alignment.bottomCenter,
              repeat: ImageRepeat.repeatY,
            ),
          ),
          child: levels(),
        )
      ],
    );
  }

  Widget levels() {
    final reversedList = levelList.reversed.toList();
    final reversedLevelUserList = levelUserList.reversed.toList();

    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 180, bottom: 100),
      child: 
        FutureBuilder(future: _nivelUsuarioFuture, builder: (context, snapshot) {
          if (snapshot.hasData) {
            return Column(
              children: List.generate(reversedList.length, (index) {
                final level = reversedList[index];

                Alignment levelAlignment(int idx) {
                  const pattern = [
                    Alignment.centerLeft,
                    Alignment.center,
                    Alignment.centerRight,
                    Alignment.center,
                  ];
                  return pattern[idx % pattern.length];
                }
            
                double? qualification;

                if (index < reversedLevelUserList.length) {
                  final aciertos = reversedLevelUserList[index]?.aciertos;

                  if (aciertos != null) {
                    qualification = (aciertos / 8) * 3;
                  } else {
                    qualification = null;
                  }
                }

                return SizedBox(
                  height: 225,
                  width: double.infinity,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      /// 🔘 BOTÓN
                      Align(
                        alignment: levelAlignment(index),
                        child: AnimatedBuilder(
                          animation: _controller,
                          builder: (context, child) {
                            return Transform.scale(
                              scale: level.nivel == currentLevel
                                  ? 1 + (_controller.value * 0.1)
                                  : 1,
                              child: child,
                            );
                          },
                          child: ButtonLevel(
                            level: (level.nivel + 1).toString(),
                            disabled: level.nivel > currentLevel,
                            qualification: qualification,
                            isCurrent: level.nivel == currentLevel,
                            onPressed: () => showDialog(index),
                          ),
                        ),
                      ),

                      /// 🧠 CARD FLOTANTE
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 350),
                        transitionBuilder: (child, animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: ScaleTransition(
                              scale: animation,
                              child: child,
                            ),
                          );
                        },
                        child: openedLevel == index
                            ? Align(
                                key: ValueKey(index),
                                alignment: levelAlignment(index),
                                child: Transform.translate(
                                  offset: const Offset(0, -150),
                                  child: ContainerLevel(
                                    chapter: widget.chapter,
                                    currentLevel: currentLevel,
                                    levelIndex: level.nivel,
                                    levelList: levelList,
                                  ),
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                );
              }),
            );
          } else if (snapshot.hasError) {
            return Text("Error: ${snapshot.error}");
          } else if (snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator();
          } else {
            return Text("");
          }
        }
      )
    );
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
    setState(() {
      openedLevel = (openedLevel == index) ? null : index;
    });
  }
}