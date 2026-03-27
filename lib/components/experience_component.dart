import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/components/avatar_notifier.dart';
import 'package:astro_wiki/data/model/nivel_experience_detail_response.dart';
import 'package:astro_wiki/data/model/nivel_experience_response.dart';
import 'package:astro_wiki/data/repository.dart';
import 'package:flutter/material.dart';

class ExperienceComponent extends StatefulWidget {
  const ExperienceComponent({super.key});

  @override
  State<ExperienceComponent> createState() => _ExperienceComponentState();
}

class _ExperienceComponentState extends State<ExperienceComponent> {
  late Future<NivelExperienceResponse> _future;
  final Repository repository = Repository();

  @override
  void initState() {
    super.initState();
    _future = repository.fetchNivelExperienceResponseInfo();
  }

  @override
  Widget build(BuildContext context) {
    final state = appStateNotifier.value;
    final int experience = state.experience;

    return FutureBuilder(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator();
        } else if (snapshot.hasData) {
          final levels = snapshot.data!.result;
          NivelExperienceDetailResponse? currentLevel;

          for (var level in levels) {
            if (experience >= level.experienceMin &&
                (level.experienceMax == null ||
                    experience < level.experienceMax!)) {
              currentLevel = level;
              break;
            }
          }

          AppUrl appUrl = AppUrl();
          int experienceMin = currentLevel?.experienceMin ?? 0;
          int experienceMax = currentLevel?.experienceMax ?? experienceMin + 1;

          double progress = 0;

          if (experienceMax > experienceMin) {
            progress = (experience - experienceMin) /
                (experienceMax - experienceMin);
          }

          progress = progress.clamp(0.0, 1.0);

          return GestureDetector(
            onTap: () => _openMenu(context, levels, currentLevel, experience),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Image.asset(
                    appUrl.buildPathAssets(currentLevel?.name ?? 'medal_bronze'),
                    width: 45,
                    height: 45,
                  ),
                  SizedBox(
                    width: 60,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        LinearProgressIndicator(
                          value: progress,
                          borderRadius: BorderRadius.circular(10),
                          backgroundColor: AppColors.light50,
                          color: AppColors.accentSelected,
                          minHeight: 10,
                        ),
                        Text('${state.experience} XP', style: TextStyles.text),
                      ],
                    ),
                  ),
                ],
              )
            ),
          );
        } else {
          return const Text("");
        }
      },
    );
  }
}

void _openMenu(BuildContext context, List<NivelExperienceDetailResponse> levels, NivelExperienceDetailResponse? currentLevel, int experience) {
  AppUrl appUrl = AppUrl();
  showMenu(
    context: context,
    color: AppColors.backgroundComponent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(32),
    ),
    position: const RelativeRect.fromLTRB(0, 85, 0, 0),
    items: [
      PopupMenuItem(
        child: Text('Experiencia: $experience XP', style: TextStyles.light,),
      ),
      for (var medal in levels)
       PopupMenuItem(
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: Container(
              width: double.infinity,
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: medal == currentLevel ? Color(0x7CFFC400) : AppColors.backgroundComponentSelected,
                border: Border.all(width: 3, color: medal == currentLevel ? AppColors.accentSelected : AppColors.backgroundComponent)
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(width: 2,),
                  Image.asset(
                    appUrl.buildPathAssets(medal.name),
                    width: 45,
                    height: 45,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(medal.description, style: TextStyles.lightSmall,),
                      if (medal.experienceMax != null)
                         Text('${medal.experienceMin} XP - ${medal.experienceMax} XP', style: TextStyles.lightSmall,)
                      else
                         Text('Más de ${medal.experienceMin} XP', style: TextStyles.lightSmall,),
                    ],
                  ),
                  if (medal == currentLevel)
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.accentSelected,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text('Actual', style: TextStyles.lightSmall,),
                    )
                  else
                    Padding(padding: EdgeInsets.symmetric(horizontal: 20, vertical: 4))
                ],
              ),
            ),
          ),
        )
    ],
  );
}