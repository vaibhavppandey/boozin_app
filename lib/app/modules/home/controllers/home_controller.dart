import 'package:get/get.dart';
import '../../../core/controllers/permissions_controller.dart';
import '../../../core/services/health_service.dart';
import '../../../core/services/logger_service.dart';
import '../../../data/models/health_data.dart';

class HomeController extends GetxController with StateMixin<FitnessProgress> {
  late final PermissionsController permissionsController;

  @override
  void onInit() {
    super.onInit();
    permissionsController = Get.find<PermissionsController>();
    _initializeHealth();
  }

  Future<void> _initializeHealth() async {
    change(null, status: RxStatus.loading());

    try {
      await _checkAndRequestPermissions();
    } catch (e) {
      change(
        null,
        status: RxStatus.error('Failed to initialize health: ${e.toString()}'),
      );
    }
  }

  Future<void> _checkAndRequestPermissions() async {
    try {
      if (!await permissionsController.isHealthConnectAvailable()) {
        change(
          null,
          status: RxStatus.error(
            'Health Connect app required. Please install from Play Store.',
          ),
        );
        return;
      }

      final hasPermissions = await permissionsController
          .hasAllRequiredPermissions();

      if (hasPermissions) {
        await fetchHealthData();
      } else {
        final deniedCount = permissionsController.deniedPermissions.length;
        final totalCount = permissionsController.permissionStatus.length;

        change(
          null,
          status: RxStatus.error(
            'Health permissions required ($deniedCount of $totalCount missing). Tap to grant permissions.',
          ),
        );
      }
    } catch (e) {
      LoggerService.to.e('Error checking permissions: $e');
      change(
        null,
        status: RxStatus.error(
          'Unable to check health permissions. Please try again.',
        ),
      );
    }
  }

  Future<bool> requestPermissions() async {
    change(state, status: RxStatus.loading());

    try {
      final granted = await permissionsController.requestAllPermissions();

      if (granted) {
        await fetchHealthData();
        return true;
      } else {
        change(
          null,
          status: RxStatus.error(
            'Permissions denied. Please grant permissions in Health Connect app.',
          ),
        );
        return false;
      }
    } catch (e) {
      LoggerService.to.e('Error requesting permissions: $e');
      change(
        null,
        status: RxStatus.error(
          'Failed to request permissions. Please try again or check Health Connect app.',
        ),
      );
      return false;
    }
  }

  Future<void> fetchHealthData() async {
    try {
      change(state, status: RxStatus.loading());

      // Add a minimum loading duration to ensure the spinner completes at least one full rotation
      final dataFetch = HealthService.fetchTodayData();
      final minimumLoading = Future.delayed(const Duration(milliseconds: 1000));

      final results = await Future.wait([dataFetch, minimumLoading]);
      final healthData = results[0] as HealthData;

      final fitnessProgress = FitnessProgress(
        data: healthData,
        goals: const FitnessGoals(),
      );

      if (healthData.steps == 0 && healthData.calories == 0) {
        change(fitnessProgress, status: RxStatus.empty());
      } else {
        change(fitnessProgress, status: RxStatus.success());
      }
    } catch (e) {
      LoggerService.to.e('Error fetching health data: $e');
      change(
        null,
        status: RxStatus.error('Failed to fetch health data: ${e.toString()}'),
      );
    }
  }

  Future<void> refreshData() async {
    await fetchHealthData();
  }

  Future<void> openSettings() async {
    await permissionsController.openHealthConnectSettings();
  }

  String get formattedSteps {
    final steps = state?.data.steps ?? 0;
    if (steps >= 1000) {
      return '${(steps / 1000).toStringAsFixed(1)}k';
    }
    return steps.toString();
  }

  String get formattedCalories {
    final calories = state?.data.calories ?? 0.0;
    if (calories >= 1000) {
      return '${(calories / 1000).toStringAsFixed(1)}k';
    }
    return calories.toStringAsFixed(0);
  }

  double get stepsProgress {
    final steps = state?.data.steps ?? 0;
    final goal = state?.goals.dailySteps ?? 10000;
    return (steps / goal).clamp(0.0, 1.0);
  }

  double get caloriesProgress {
    final calories = state?.data.calories ?? 0.0;
    final goal = state?.goals.dailyCalories ?? 500.0;
    return (calories / goal).clamp(0.0, 1.0);
  }

  FitnessProgress? get fitnessProgress => state;
}
