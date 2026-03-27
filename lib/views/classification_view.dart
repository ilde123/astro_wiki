import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/components/app_bar_component.dart';
import 'package:astro_wiki/components/bottom_app_bar_component.dart';
import 'package:astro_wiki/components/classification_item.dart';
import 'package:astro_wiki/data/model/usuario_detail_response.dart';
import 'package:astro_wiki/data/model/usuario_response.dart';
import 'package:astro_wiki/data/repository.dart';
import 'package:flutter/material.dart';

class ClassificationView extends StatefulWidget {
  const ClassificationView({super.key});

  @override
  State<ClassificationView> createState() => _ClassificationViewState();
}

class _ClassificationViewState extends State<ClassificationView> {
  final Repository _repository = Repository();
  late Future<UsuarioResponse> _usersFuture;
  List<UsuarioDetailResponse> usersList = [];

  @override
  void initState() {
    super.initState();
    _initUsers();
  }

  void _initUsers() {
    _usersFuture = _repository.fetchUsuariosResponseInfo().then((data) {
      usersList.addAll(data.resultList!);

      if (!mounted) return data;
      setState(() {});
      return data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComponent(),
      body: body(context),
      bottomNavigationBar: BottomAppBarComponent(isHistoryActive: false, isSearchActive: false, isHomeActive: false, isSettingsActive: false, isClassificatioActive: true,)
    );
  }

  Widget body(context) {
    Size size = MediaQuery.of(context).size;

    return Container(
      color: AppColors.background,
      child: Center(
        child: Container(
          width: size.width / 1.1,
          height: size.height / 1.2,
          decoration: BoxDecoration(
            color: AppColors.backgroundComponent,
            borderRadius: BorderRadius.circular(20)
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text('Clasificación', style: TextStyles.light,),
              Container(
                width: size.width / 1.2,
                height: size.height / 1.6,
                decoration: BoxDecoration(
                  color: AppColors.backgroundComponentSelected,
                  borderRadius: BorderRadius.circular(20)
                ),
                child: FutureBuilder<UsuarioResponse>(
                  future: _usersFuture,
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: ListView.separated(
                          separatorBuilder: (context, index) {
                            return Divider(
                              height: 3,
                            );
                          },
                          itemCount: usersList.length,
                          itemBuilder: (context, index) {
                            return ClassificationItem(user: usersList[index], index: index);
                          }
                        ),
                      );
                    } else if (snapshot.connectionState == ConnectionState.waiting) {
                      return CircularProgressIndicator();
                    } else if (snapshot.hasError) {
                      return Text("Error: ${snapshot.error}");
                    } else {
                      return const Text("No hay resultados");
                    }
                  },
                ),
              )
            ],
          ),
        )
      ),
    );
  }
}
