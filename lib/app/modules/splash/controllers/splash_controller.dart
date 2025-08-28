import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  final showBoozinText = false.obs;
  final showFitnessText = false.obs;

  @override
  void onInit() {
    super.onInit();
    _runSequence();
  }

  void _runSequence() async {
    await Future.delayed(const Duration(milliseconds: 500));

    showBoozinText.value = true;
    showFitnessText.value = true;

    await Future.delayed(const Duration(milliseconds: 1500));
    Get.offAllNamed(Routes.HOME);
  }
}
