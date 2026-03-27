import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/button_styles.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/components/app_bar_component.dart';
import 'package:astro_wiki/components/bottom_app_bar_component.dart';
import 'package:astro_wiki/components/button.dart';
import 'package:flutter/material.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  List<DropdownMenuEntry<String>> get items {
    return [
      DropdownMenuEntry(label: 'Estrella', value: 'estrella',),
      DropdownMenuEntry(label: 'Planeta', value: 'planeta',),
      DropdownMenuEntry(label: 'Catálogo Messier', value: 'messier',),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComponent(),
      body: body(context),
      bottomNavigationBar: BottomAppBarComponent(isHistoryActive: false, isSearchActive: true, isHomeActive: false, isSettingsActive: false, isClassificatioActive: false,)
    );
  }

  Container body(context) {
    return Container(
      color: AppColors.background,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  color: AppColors.primary,
                  child: DropdownButtonFormField<String>(
                    items: items.map((DropdownMenuEntry<String> entry) {
                      return DropdownMenuItem<String>(
                        onTap: () {
                          
                        },
                        value: entry.value,
                        child: Text(entry.label, style: TextStyles.bodyText,),
                      );
                    }).toList(),
                    onChanged: (String? value) {
                      
                    },
                    hint: Text('Selecione tipo de objeto', style: TextStyles.buttonText,),
                    decoration: InputDecoration(
                      labelStyle: TextStyles.buttonText,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    dropdownColor: AppColors.primaryButton,
                  ),
                ),
              ),
              SizedBox(height: 10,),
              Button(
                onPressed: () {},
                disabled: false,
                style: ButtonStyles.lightButton,
                size: ButtonStyles.small,
                child: Text('Buscar', style: TextStyles.bodyText),
              ),
            ],
          ),
        ),
      )
    );
  }
}