import '../models/letter_dimension.dart';

class SplashConstants {
  static const int animationDurationMs = 1000;
  static const int initialDelayMs = 500;
  static const int navigationDelayMs = 1500;

  static const String fitnessText = 'Fitness';

  static const double logoHeight = 80.0;
  static const double fitnessSpacing = 15.0;

  static const Map<String, LetterDimension> letterDimensions = {
    'b': LetterDimension(width: 33.0, height: 49.0),
    'oo': LetterDimension(width: 71.0, height: 39.0),
    'z': LetterDimension(width: 26.0, height: 33.0),
    'i': LetterDimension(width: 35.0, height: 77.0),
    'n': LetterDimension(width: 28.0, height: 34.0),
  };

  static const double letterSpacing = 2.0;
}
