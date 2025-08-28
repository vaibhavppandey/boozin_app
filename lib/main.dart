import 'package:boozin_fitness_app/app/core/constants/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'app/routes/app_pages.dart';

void main() {
  runApp(
    ScreenUtilInit(
      designSize: Size(AppDimensions.width, AppDimensions.height),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return GetMaterialApp(
          title: "Boozin",
          initialRoute: AppPages.splash,
          getPages: AppPages.routes,
        );
      },
    ),
  );
}
