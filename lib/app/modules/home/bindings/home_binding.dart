import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // Main controller - lazy loaded
    Get.lazyPut<HomeController>(
      () => HomeController(),
      fenix: true, // Keeps controller alive even when not used
    );

    // You can add more dependencies here:
    // Get.lazyPut<ApiService>(() => ApiService());
    // Get.lazyPut<DatabaseService>(() => DatabaseService());
  }
}
