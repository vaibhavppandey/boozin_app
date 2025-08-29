import 'package:get/get.dart';
import 'package:logger/logger.dart';

class LoggerService extends GetxService {
  static LoggerService get to => Get.find();

  late final Logger _logger;

  @override
  void onInit() {
    super.onInit();
    _logger = Logger(
      printer: PrettyPrinter(
        methodCount: 0,
        errorMethodCount: 5,
        lineLength: 50,
        colors: true,
        printEmojis: false,
        printTime: true,
      ),
    );
  }

  void d(String message) => _logger.d(message);
  void i(String message) => _logger.i(message);
  void w(String message) => _logger.w(message);
  void e(String message) => _logger.e(message);
  void wtf(String message) => _logger.wtf(message);
}
