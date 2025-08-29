class BAssets {
  static const String _lightPath = 'assets/light';
  static const String _svgLightPath = 'assets/svg/light';
  static const String _svgDarkPath = 'assets/svg/dark';

  static const String b = '$_lightPath/b.svg';
  static const String oo = '$_lightPath/oo.svg';
  static const String z = '$_lightPath/z.svg';
  static const String i = '$_lightPath/i.svg';
  static const String n = '$_lightPath/n.svg';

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
    return '$_lightPath/$letter.svg';
  }
}
