import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/components/bottom_app_bar_item.dart';
import 'package:astro_wiki/views/classification_view.dart';
import 'package:astro_wiki/views/history_view.dart';
import 'package:astro_wiki/views/home_view.dart';
import 'package:astro_wiki/views/search_view.dart';
import 'package:astro_wiki/views/settings_view.dart';
import 'package:flutter/material.dart';

class BottomAppBarComponent extends StatefulWidget {
  const BottomAppBarComponent({super.key, required this.isHistoryActive, required this.isSearchActive, required this.isHomeActive, required this.isSettingsActive, required this.isClassificatioActive});

  final bool isHistoryActive;
  final bool isSearchActive;
  final bool isHomeActive;
  final bool isSettingsActive;
  final bool isClassificatioActive;

  @override
  State<BottomAppBarComponent> createState() => _BottomAppBarComponentState();
}

class _BottomAppBarComponentState extends State<BottomAppBarComponent> {

  @override
  Widget build(BuildContext context) {
    AppUrl appUrl = AppUrl();
    return BottomAppBar(
      color: AppColors.primary,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          BottomAppBarItem(onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HistoryView()),
            );
          }, urlImage: appUrl.buildPathAssets('history'), isActive: widget.isHistoryActive,),
          BottomAppBarItem(onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SearchView()),
            );
          },
          urlImage: appUrl.buildPathAssets('search'), isActive: widget.isSearchActive,),
          BottomAppBarItem(onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HomeView()),
            );
          }, urlImage: appUrl.buildPathAssets('home'), isActive: widget.isHomeActive,),
          BottomAppBarItem(onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ClassificationView()),
            );
          },
          urlImage: appUrl.buildPathAssets('classification'), isActive: widget.isClassificatioActive,),
          BottomAppBarItem(onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SettingsView()),
            );
          },
          urlImage: appUrl.buildPathAssets('settings'), isActive: widget.isSettingsActive,),
        ],
      ),
    );
  }
}