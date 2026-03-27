import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/components/achievement_component_items.dart';
import 'package:flutter/material.dart';

class AchievementComponent extends StatelessWidget {
  AchievementComponent({
    super.key,
    required this.scrollDirection,
  });

  final Axis scrollDirection;

  final List<String> planets = [
    'Mercurio',
    'Venus',
    'Tierra',
    'Marte',
    'Jupiter',
    'Saturno',
    'Urano',
    'Neptuno',
  ];

  final List<String> astronomers = [
    'Galileo',
    'Kepler',
    'Tycho',
    'Copernico',
    'Carl sagan',
    'Hubble',
  ];

  final List<String> stars = [
    'Sol',
    'Sirio',
    'Alfa Centauri',
    'Antares',
    'Polaris',
    'Betelgeuse',
    'Vega',
    'Rigel',
    'Albireo',
  ];

  final List<String> galaxies = [
    'Andromeda',
    'Centaurus A',
    'Galaxia del Cigarro',
    'Galaxia del Ojo Negro',
    'Galaxia del Remolino',
    'Galaxia del Molinete',
    'Galaxia del Triángulo',
    'Galaxia del Sombrero',
    'Gran Nube Magallanes',
    'Vía Lactea',
  ];

  final List<String> comets = [
    'Hale Bopp',
    'Halley',
    'Hyakutake',
    'Mcnaught',
    'Shoemaker Levy 9',
  ];

  final List<String> structures = [
    'Agujero Negro',
    'Blazar',
    'Colisión Galaxias',
    'Cúmulo Globular',
    'Estrella de Neutrones',
    'Magnetar',
    'Nebulosa de Emisión',
    'Púlsar',
    'Quasar',
    'Supernova',
  ];

  final List<String> missions = [
    'Mars Rovers',
    'Programa Apollo',
    'Programa Soyuz',
    'Programa Voyager',
    'Transbordador Espacial',
  ];

  final List<String> moons = [
    'Europa',
    'Ganímedes',
    'Ío',
    'Luna',
    'Titán',
    'Triton',
  ];

  final List<String> planetsImages = [
    'Mercurio',
    'Venus',
    'Tierra',
    'Marte',
    'Jupiter',
    'Saturno',
    'Urano',
    'Neptuno',
  ];

  final List<String> astronomersImages = [
    'galileo_galilei',
    'kepler',
    'tycho',
    'copernico',
    'carl-sagan',
    'edwin_hubble',
  ];

  final List<String> starsImages = [
    'sol',
    'sirio',
    'alfa_centauri',
    'antares',
    'polaris',
    'betelgeuse',
    'vega',
    'rigel',
    'albireo',
  ];

  final List<String> galaxiesImages = [
    'andromeda',
    'centaurus_a',
    'galaxia_del_cigarro',
    'galaxia_del_ojo_negro',
    'galaxia_del_remolino',
    'galaxia_del_molinete',
    'galaxia_triamgulo',
    'galaxia_sombrero',
    'gran_nube_magallanes',
    'via_lactea',
  ];

  final List<String> cometsImages = [
    'hale_bopp',
    'halley',
    'hyakutake',
    'mcnaught',
    'shoemaker_levy_9',
  ];

  final List<String> structuresImages = [
    'agujero_negro',
    'blazar',
    'colision_galaxias',
    'cumulo_globular',
    'estrella_de_neutrones',
    'magnetar',
    'nebulosa_de_emision',
    'pulsar',
    'quasar',
    'supernova',
  ];

  final List<String> missionsImages = [
    'mars_rovers',
    'programa_apollo',
    'programa_soyuz',
    'programa_voyager',
    'transbordador_espacial',
  ];

  final List<String> moonsImages = [
    'europa',
    'ganimedes',
    'io',
    'Luna',
    'titan',
    'triton',
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: MediaQuery.of(context).size.height - 200,
        width: MediaQuery.of(context).size.width - 50,
        decoration: BoxDecoration(
          color: AppColors.backgroundComponent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: ListView(
          scrollDirection: scrollDirection,
          children: [
            AchievementComponentItems(title: 'Planetas', name: planets, images: planetsImages, type: 'planets', color: AppColors.success, textStyle: TextStyles.success,),
            const SizedBox(height: 16, width: 16,),
            AchievementComponentItems(title: 'Estrellas', name: stars, images: starsImages, type: 'stars', color: AppColors.purple, textStyle: TextStyles.purple),
            const SizedBox(height: 16, width: 16,),
            AchievementComponentItems(title: 'Astrónomos', name: astronomers, images: astronomersImages, type: 'astronomers', color: AppColors.accent, textStyle: TextStyles.bodyText),
            const SizedBox(height: 16, width: 16,),
            AchievementComponentItems(title: 'Galaxias', name: galaxies, images: galaxiesImages, type: 'galaxies', color: AppColors.danger, textStyle: TextStyles.danger),
            const SizedBox(height: 16, width: 16,),
            AchievementComponentItems(title: 'Cometas', name: comets, images: cometsImages, type: 'comets', color: AppColors.light, textStyle: TextStyles.light),
            const SizedBox(height: 16, width: 16,),
            AchievementComponentItems(title: 'Lunas', name: moons, images: moonsImages, type: 'moons', color: AppColors.info, textStyle: TextStyles.info),
            const SizedBox(height: 16, width: 16,),
            AchievementComponentItems(title: 'Estructuras Astrofísicas Extremas', name: structures, type: 'extreme_astrophysical_structures', images: structuresImages, color: AppColors.accentSelected, textStyle: TextStyles.secondary),
            const SizedBox(height: 16, width: 16,),
            AchievementComponentItems(title: 'Misiones', name: missions,  images: missionsImages, type: 'missions', color: AppColors.orange, textStyle: TextStyles.orange),
          ],
        ),
      )
    );
  }
}