import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../data/assets.dart';
import '../constants/splash_constants.dart';

class BoozinLogo extends StatelessWidget {
  final bool isDark;
  final bool includeI;

  const BoozinLogo({super.key, required this.isDark, this.includeI = true});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _buildLetter('b'),
        SizedBox(width: SplashConstants.letterSpacing.w),
        _buildLetter('oo'),
        SizedBox(width: SplashConstants.letterSpacing.w),
        _buildLetter('z'),
        SizedBox(width: SplashConstants.letterSpacing.w),
        if (includeI)
          _buildLetter('i')
        else
          SizedBox(width: SplashConstants.letterDimensions['i']!.width.w),
        SizedBox(width: SplashConstants.letterSpacing.w),
        _buildLetter('n'),
      ],
    );
  }

  Widget _buildLetter(String letter) {
    final dimensions = SplashConstants.letterDimensions[letter]!;
    return SvgPicture.asset(
      BAssets.getLogoAsset(letter, isDark: isDark),
      width: dimensions.width.w,
      height: dimensions.height.h,
    );
  }
}
