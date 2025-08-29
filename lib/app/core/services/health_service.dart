import 'package:health/health.dart';
import '../../data/models/health_data.dart';
import '../controllers/permissions_controller.dart';
import 'logger_service.dart';
import 'package:get/get.dart';

class HealthService {
  static Future<Health> _getHealthInstance() async {
    final permissionsController = Get.find<PermissionsController>();
    await permissionsController.ensureHealthConfigured();
    return permissionsController.healthInstance!;
  }

  static Future<bool> _checkPermissionsForDataFetch() async {
    try {
      final permissionsController = Get.find<PermissionsController>();

      final hasStepsPermission = await permissionsController.hasPermissionFor(
        HealthDataType.STEPS,
      );

      return hasStepsPermission;
    } catch (e) {
      LoggerService.to.e('Error checking permissions: $e');
      return false;
    }
  }

  static Future<HealthData> fetchTodayData() async {
    try {
      await _getHealthInstance();

      final hasPermissions = await _checkPermissionsForDataFetch();
      if (!hasPermissions) {
        return HealthData.empty;
      }

      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);

      final steps = await _fetchSteps(midnight, now);
      final calories = await _fetchCalories(midnight, now);

      return HealthData(steps: steps, calories: calories, lastUpdated: now);
    } catch (e) {
      LoggerService.to.e('Error fetching health data: $e');
      return HealthData.empty;
    }
  }

  static Future<int> _fetchSteps(DateTime start, DateTime end) async {
    try {
      final health = await _getHealthInstance();
      final stepsData = await health.getTotalStepsInInterval(start, end);
      return stepsData ?? 0;
    } catch (e) {
      return await _fetchStepsFromHealthData(start, end);
    }
  }

  static Future<int> _fetchStepsFromHealthData(
    DateTime start,
    DateTime end,
  ) async {
    try {
      final health = await _getHealthInstance();
      final healthData = await health.getHealthDataFromTypes(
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
      return totalSteps;
    } catch (e) {
      return 0;
    }
  }

  static Future<double> _fetchCalories(DateTime start, DateTime end) async {
    try {
      double totalCalories = await _fetchTotalCaloriesBurned(start, end);
      return totalCalories;
    } catch (e) {
      LoggerService.to.e('Error fetching calories: $e');
      return 0.0;
    }
  }

  static Future<double> _fetchTotalCaloriesBurned(
    DateTime start,
    DateTime end,
  ) async {
    try {
      final health = await _getHealthInstance();
      final healthData = await health.getHealthDataFromTypes(
        types: [HealthDataType.TOTAL_CALORIES_BURNED],
        startTime: start,
        endTime: end,
      );

      double totalCalories = 0.0;
      for (final point in healthData) {
        if (point.type == HealthDataType.TOTAL_CALORIES_BURNED) {
          final value = point.value as NumericHealthValue;
          totalCalories += value.numericValue;
        }
      }
      return totalCalories;
    } catch (e) {
      return 0.0;
    }
  }
}
