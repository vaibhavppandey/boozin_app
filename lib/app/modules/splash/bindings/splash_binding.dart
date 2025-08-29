import 'package:get/get.dart';

import '../../../core/controllers/permissions_controller.dart';
import '../../../core/services/logger_service.dart';
import '../controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<LoggerService>(LoggerService(), permanent: true);

    Get.put<PermissionsController>(PermissionsController(), permanent: true);

    Get.lazyPut<SplashController>(() => SplashController());
  }
}
