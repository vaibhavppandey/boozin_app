import 'package:get/get.dart';
import 'package:health/health.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:developer' as dev;

class HealthController extends GetxController {
  final Health _health = Health();

  final Rx<int> _steps = 0.obs;
  final Rx<double> _calories = 0.0.obs;
  final Rx<bool> _isLoading = false.obs;
  final Rx<bool> _hasPermissions = false.obs;
  final Rx<String> _errorMessage = ''.obs;

  int get steps => _steps.value;
  double get calories => _calories.value;
  bool get isLoading => _isLoading.value;
  bool get hasPermissions => _hasPermissions.value;
  String get errorMessage => _errorMessage.value;

  static const List<HealthDataType> types = [
    HealthDataType.STEPS,
    HealthDataType.ACTIVE_ENERGY_BURNED,
  ];

  static const List<HealthDataAccess> permissions = [
    HealthDataAccess.READ,
    HealthDataAccess.READ,
  ];

  @override
  void onInit() {
    super.onInit();
    _initializeHealth();
  }

  Future<void> _initializeHealth() async {
    try {
      _isLoading.value = true;

      await _health.configure();

      await _checkPermissions();

      if (_hasPermissions.value) {
        await fetchHealthData();
      }
    } catch (e) {
      _errorMessage.value = 'Failed to initialize health: ${e.toString()}';
      Get.snackbar(
        'Health Error',
        'Failed to initialize health services',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> _checkPermissions() async {
    try {
      final activityRecognition = await Permission.activityRecognition.status;
      final location = await Permission.location.status;

      final healthPermissions = await _health.hasPermissions(types);

      _hasPermissions.value =
          healthPermissions == true &&
          activityRecognition.isGranted &&
          location.isGranted;
    } catch (e) {
      _hasPermissions.value = false;
      _errorMessage.value = 'Failed to check permissions: ${e.toString()}';
    }
  }

  Future<bool> requestPermissions() async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      await Permission.activityRecognition.request();
      await Permission.location.request();

      await _health.requestAuthorization(types, permissions: permissions);

      await _checkPermissions();

      if (_hasPermissions.value) {
        Get.snackbar(
          'Success',
          'Health permissions granted successfully',
          snackPosition: SnackPosition.BOTTOM,
        );
        await fetchHealthData();
        return true;
      } else {
        _errorMessage.value = 'Some permissions were not granted';
        Get.snackbar(
          'Permissions Required',
          'Please grant all permissions to access health data',
          snackPosition: SnackPosition.BOTTOM,
        );
        return false;
      }
    } catch (e) {
      _errorMessage.value = 'Failed to request permissions: ${e.toString()}';
      Get.snackbar(
        'Permission Error',
        'Failed to request permissions',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> fetchHealthData() async {
    if (!_hasPermissions.value) {
      _errorMessage.value = 'Permissions not granted';
      return;
    }

    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);

      await _fetchSteps(midnight, now);

      await _fetchCalories(midnight, now);
    } catch (e) {
      _errorMessage.value = 'Failed to fetch health data: ${e.toString()}';
      Get.snackbar(
        'Data Error',
        'Failed to fetch health data',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> _fetchSteps(DateTime start, DateTime end) async {
    try {
      final stepsData = await _health.getTotalStepsInInterval(start, end);
      _steps.value = stepsData ?? 0;
    } catch (e) {
      dev.log('Error fetching steps: $e');
      await _fetchStepsFromHealthData(start, end);
    }
  }

  Future<void> _fetchStepsFromHealthData(DateTime start, DateTime end) async {
    try {
      final healthData = await _health.getHealthDataFromTypes(
        types: [HealthDataType.STEPS],
        startTime: start,
        endTime: end,
      );

      int totalSteps = 0;
      for (final point in healthData) {
        if (point.type == HealthDataType.STEPS) {
          final value = point.value as NumericHealthValue;
          totalSteps += value.numericValue.toInt();
        }
      }
      _steps.value = totalSteps;
    } catch (e) {
      dev.log('Error fetching steps from health data: $e');
      _steps.value = 0;
    }
  }

  Future<void> _fetchCalories(DateTime start, DateTime end) async {
    try {
      final healthData = await _health.getHealthDataFromTypes(
        types: [HealthDataType.ACTIVE_ENERGY_BURNED],
        startTime: start,
        endTime: end,
      );

      double totalCalories = 0.0;
      for (final point in healthData) {
        if (point.type == HealthDataType.ACTIVE_ENERGY_BURNED) {
          final value = point.value as NumericHealthValue;
          totalCalories += value.numericValue;
        }
      }
      _calories.value = totalCalories;
    } catch (e) {
      dev.log('Error fetching calories: $e');
      _calories.value = 0.0;
    }
  }

  Future<void> refreshData() async {
    await fetchHealthData();
  }

  Future<void> openSettings() async {
    await openAppSettings();
  }

  void clearError() {
    _errorMessage.value = '';
  }

  String get formattedSteps {
    if (_steps.value >= 1000) {
      return '${(_steps.value / 1000).toStringAsFixed(1)}k';
    }
    return _steps.value.toString();
  }

  String get formattedCalories {
    return _calories.value.toStringAsFixed(0);
  }

  double get stepsProgress {
    const dailyGoal = 10000;
    return (_steps.value / dailyGoal).clamp(0.0, 1.0);
  }

  double get caloriesProgress {
    const dailyGoal = 500;
    return (_calories.value / dailyGoal).clamp(0.0, 1.0);
  }
}
