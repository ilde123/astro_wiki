import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/app/button_styles.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/components/button.dart';
import 'package:astro_wiki/data/model/nivel_detail_response.dart';
import 'package:astro_wiki/views/test_view.dart';
import 'package:flutter/material.dart';

class ParchmentComponent extends StatefulWidget {
  const ParchmentComponent({
    super.key,
    required this.chapter,
    required this.levelList,
    required this.levelIndex,
    required this.currentLevel
  });

  final List<NivelDetailResponse> levelList;
  final int currentLevel;
  final int levelIndex;
  final int chapter;

  @override
  State<ParchmentComponent> createState() => _ParchmentComponentState();
}

class _ParchmentComponentState extends State<ParchmentComponent> {
  List<String> textsLevel = [
    'Cosmic ipsum dust opposition crater deep space supernova gravitational constant culmination asteroid twinkling ionosphere space station gas giant occultation Mars Uranus Pluto satellite Doppler shift free fall ice giant celestial coordinates black hole retrograde shooting star revolve radiation nova total eclipse red dwarf vernal equinox zodiac meteoroid north star waxing Earth pulsar penumbra partial eclipse galaxy sky solar system gamma ray planetary nebula bolometer Mercury perihelion rocket meridian',
    'Saturn terminator celestial coordinates astronomical unit half moon singularity precession equinox Mars deep space Kuiper belt sunspot meteorite moon constellation perihelion mass Alpha Centauri Lagrange points interstellar dust wavelength falling star telemetry satellite phase astronomer superior planets inclination quasar gravitational lens vacuum heliocentric planetoid axial tilt minor planet sun red giant star planet pulsar Milky Way exoplanet kiloparsec terrestrial north star supernova ecliptic limb azimuth',
    'Terrestrial Venus solar Kepler´s laws total eclipse retrograde red shift wormhole interstellar partial eclipse escape velocity transparency starlight circumpolar comet quasar neutron star conjunction Doppler shift meteoroid free fall cosmonaut event horizon Alpha Centauri full moon rocket Drake equation ice giant perturbation nadir flyby twinkling binary star radiant gravitational constant red giant star meteorite inclination space docking dark matter Mercury planetoid equinox vacuum parallax space station nebula'
  ];
  String textButtonNext = 'Siguiente';
  String buttonColor = 'light'; 
  int indexText = 0;

  @override
  Widget build(BuildContext context) {
    AppUrl appUrl = AppUrl();
    Size size = MediaQuery.of(context).size;
    return Positioned(
      top: size.height / 10,
      left: size.width / 10,
      child: Container(
        width: size.width / 1.2,
        height: size.height / 1.2,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(appUrl.buildPathAssets('parchment')),
            fit: BoxFit.cover,
            alignment: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            SizedBox(
              height: size.height / 1.5,
              width: size.width / 1.3,
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 100),
                  child: Scrollbar(
                    child: Text(textsLevel[indexText], style: TextStyles.text, textAlign: TextAlign.justify,)
                  ),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(child: SizedBox()),
                Button(
                  onPressed: () {
                    setState(() {
                      if (indexText != 0) {
                        indexText--;
                        textButtonNext = 'Siguiente';
                        buttonColor = 'light';
                      }
                    });
                  },
                  disabled: false,
                  style: ButtonStyles.rounded,
                  size: ButtonStyles.small,
                  child: Text('Anterior', style: TextStyles.buttonSecondText,)
                ),
                SizedBox(width: 10,),
                Button(
                  onPressed: () {
                    setState(() {
                      if (indexText < textsLevel.length - 1) {
                        indexText++;
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => TestView(key: UniqueKey(), chapter: widget.chapter, currentLevel: widget.levelIndex,)),
                        );
                      }

                      if (indexText == textsLevel.length - 1) {
                        textButtonNext = 'Fin';
                        buttonColor = 'primary';
                      }
                    });
                  },
                  disabled: false,
                  style: ButtonStyles.rounded,
                  size: ButtonStyles.small,
                  color: buttonColor == 'light' ? AppColors.light : AppColors.accent,
                  child: Text(textButtonNext, style: buttonColor == 'light' ? TextStyles.buttonSecondText : TextStyles.light,)
                ),
                Expanded(child: SizedBox()),
              ],
            )
          ],
        ),
      ),
    );
  }
}