class AppUrl {
  static const String urlAssets = 'assets/images/';
  static const String urlAudios = 'audios/';
  static const String urlAchievements = 'achievements/';
  static const String urlPlanets = 'planets/';
  static const String urlAstronomers = 'astronomers/';
  static const String urlStars = 'stars/';
  static const String urlGalaxies = 'galaxies/';
  static const String urlStructures = 'extreme_astrophysical_structures/';
  static const String urlMoons = 'moons/';
  static const String urlComets = 'comets/';
  static const String urlMissions = 'missions/';
  static const String urlBackgrounds = 'backgrounds/';
  static const String urlChapters = 'chapters/';
  static const String urlLogin = 'login/';
  static const String urlCharapters = 'charapters/';
  static const String urlAvatars = 'avatars/';
  static const String xtension = '.png';
  static const String xtensionAudio = '.mp3';

  static const String mercurio = 'Mercurio';
  static const String venus = '';
  static const String tierra = '';
  static const String marte = '';
  static const String jupiter = '';
  static const String saturno = '';
  static const String urano = '';
  static const String neptuno = 'Neptuno';

  String buildPathAchievement(String category, String name) {
    return '${AppUrl.urlAssets}${AppUrl.urlAchievements}$category/$name${AppUrl.xtension}';
  }

  String buildPathAssets(String name) {
    return '${AppUrl.urlAssets}$name${AppUrl.xtension}';
  }

  String buildPathAudios(String name) {
    return '${AppUrl.urlAudios}$name${AppUrl.xtensionAudio}';
  }

  String buildPathBackground(String name) {
    return '${AppUrl.urlAssets}${AppUrl.urlBackgrounds}$name${AppUrl.xtension}';
  }

  String buildPathBackgroundChapter(String name) {
    return '${AppUrl.urlAssets}${AppUrl.urlBackgrounds}${AppUrl.urlChapters}$name${AppUrl.xtension}';
  }

  String buildPathBackgroundLogin(String name) {
    return '${AppUrl.urlAssets}${AppUrl.urlBackgrounds}${AppUrl.urlLogin}$name${AppUrl.xtension}';
  }

  String buildPathCharapter(String name) {
    return '${AppUrl.urlAssets}${AppUrl.urlCharapters}$name${AppUrl.xtension}';
  }

  String buildPathAvatar(String name) {
    return '${AppUrl.urlAssets}${AppUrl.urlAvatars}$name${AppUrl.xtension}';
  }
}