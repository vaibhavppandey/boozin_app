import 'package:flutter/material.dart';

class LetterDimension {
  final double width;
  final double height;

  const LetterDimension({required this.width, required this.height});

  Size get size => Size(width, height);
}
