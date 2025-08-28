class BAssets {
  static const String _svgLightPath = 'assets/svg/light';
  static const String _svgDarkPath = 'assets/svg/dark';

  static const String b = '$_svgLightPath/b.svg';
  static const String oo = '$_svgLightPath/oo.svg';
  static const String z = '$_svgLightPath/z.svg';
  static const String i = '$_svgLightPath/i.svg';
  static const String n = '$_svgLightPath/n.svg';

  static const String footsteps = '$_svgLightPath/footsteps.svg';
  static const String kcal = '$_svgLightPath/kcal.svg';

  static String getAssetPath(String fileName, {bool isDark = false}) {
    if (isDark) {
      return '$_svgDarkPath/$fileName';
    }
    return '$_svgLightPath/$fileName';
  }

  static String getLogoAsset(String letter, {bool isDark = false}) {
    if (isDark) {
      return '$_svgDarkPath/$letter.svg';
    }
    return '$_svgLightPath/$letter.svg';
  }

  static String getFootstepsIcon({bool isDark = false}) {
    if (isDark) {
      return '$_svgDarkPath/footsteps.svg';
    }
    return '$_svgLightPath/footsteps.svg';
  }

  static String getKcalIcon({bool isDark = false}) {
    if (isDark) {
      return '$_svgDarkPath/kcal.svg';
    }
    return '$_svgLightPath/kcal.svg';
  }
}
