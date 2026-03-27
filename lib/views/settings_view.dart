import 'package:astro_wiki/app/app_audio_player.dart';
import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/components/app_bar_component.dart';
import 'package:astro_wiki/components/bottom_app_bar_component.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {

  bool soundEffects = true;
  final audio = AppAudioPlayer();

  double _volume = 0.5;

  void _initVolume() async {
    final prefs = await SharedPreferences.getInstance();
    _volume = prefs.getDouble('volume')!;
  }

  void _initSoundEffects() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      soundEffects = prefs.getBool('sound_effects') ?? true;
    });
  }

  Future<void> _toggleSoundEffects(bool value) async {

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('sound_effects', value);

    setState(() {
      soundEffects = value;
    });
  }

  Future<void> _toggleMusic() async {

    await audio.toggleMusic();

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _initVolume();
    _initSoundEffects();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBarComponent(),
      backgroundColor: AppColors.backgroundComponent,

      body: Center(
        child: Container(
          height: 400,
          width: 260,
          decoration: BoxDecoration(
            color: AppColors.backgroundComponentSelected,
            borderRadius: BorderRadius.circular(20),
          ),

          child: Column(
            children: [
              const SizedBox(height: 16),

              Text(
                'Configuración',
                style: TextStyles.titleContainerLevel,
              ),

              const Padding(
                padding: EdgeInsets.all(16),
                child: Divider(),
              ),

              Text(
                'Audio',
                style: TextStyles.titleContainerLevel,
              ),

              const SizedBox(height: 16),

              /// MUSICA
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [

                  Text(
                    'Música de fondo',
                    style: TextStyles.titleContainerLevel,
                  ),

                  Switch(
                    value: audio.isMusicEnabled,
                    onChanged: (_) => _toggleMusic(),
                  ),
                ],
              ),

              /// EFECTOS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [

                  Text(
                    'Efectos de sonido',
                    style: TextStyles.titleContainerLevel,
                  ),

                  Switch(
                    value: soundEffects,
                    onChanged: (value) => _toggleSoundEffects(value),
                  ),
                ],
              ),

              /// VOLUMEN
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [

                  Text(
                    'Volumen',
                    style: TextStyles.titleContainerLevel,
                  ),

                  SizedBox(
                    width: 125,
                    child: Slider(
                      value: _volume,
                      divisions: 10,
                      max: 1,
                      label: (_volume * 10).toStringAsFixed(0),
                      onChanged: (value) async {
                        final prefs = await SharedPreferences.getInstance();
                        prefs.setDouble('volume', _volume);

                        setState(() {
                          _volume = value;
                          AppAudioPlayer().volume = _volume;
                        });
                      },
                    ),
                  ),
                ],
              ),

              const Padding(
                padding: EdgeInsets.all(16),
                child: Divider(),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomAppBarComponent(
        isHistoryActive: false,
        isSearchActive: false,
        isHomeActive: false,
        isSettingsActive: true,
        isClassificatioActive: false,
      ),
    );
  }
}