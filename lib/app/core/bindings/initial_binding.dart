import 'package:boozin_fitness_app/app/core/controllers/permissions_controller.dart';
import 'package:get/get.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<PermissionsController>(PermissionsController(), permanent: true);
  }
}
