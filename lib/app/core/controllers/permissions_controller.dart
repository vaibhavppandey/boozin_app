import 'package:get/get.dart';
import 'package:health/health.dart';
import 'package:permission_handler/permission_handler.dart';

import '../services/logger_service.dart';

class PermissionsController extends GetxController {
  static PermissionsController get to => Get.find();

  Health? _health;
  final RxBool _isConfigured = false.obs;
  final RxBool _isLoading = false.obs;
  final RxMap<HealthDataType, bool> _permissionStatus =
      <HealthDataType, bool>{}.obs;

  static const List<HealthDataType> requiredDataTypes = [
    HealthDataType.STEPS,
    HealthDataType.TOTAL_CALORIES_BURNED,
  ];

  static const List<HealthDataAccess> requiredPermissions = [
    HealthDataAccess.READ,
    HealthDataAccess.READ,
  ];

  bool get isConfigured => _isConfigured.value;
  bool get isLoading => _isLoading.value;
  Map<HealthDataType, bool> get permissionStatus => _permissionStatus;
  bool get hasAllPermissions =>
      _permissionStatus.values.isNotEmpty &&
      _permissionStatus.values.every((granted) => granted);

  Health? get healthInstance => _health;

  List<HealthDataType> get grantedPermissions => _permissionStatus.entries
      .where((entry) => entry.value)
      .map((entry) => entry.key)
      .toList();

  List<HealthDataType> get deniedPermissions => _permissionStatus.entries
      .where((entry) => !entry.value)
      .map((entry) => entry.key)
      .toList();

  @override
  void onInit() {
    super.onInit();
    _initializeHealth();
  }

  /// Public method to ensure Health instance is initialized
  Future<void> ensureHealthConfigured() async {
    if (!_isConfigured.value) {
      await _initializeHealth();
    }
  }

  Future<void> _initializeHealth() async {
    try {
      _health = Health();
      await _health!.configure();
      _isConfigured.value = true;
    } catch (e) {
      LoggerService.to.e('Failed to configure Health instance: $e');
      _isConfigured.value = false;
    }
  }

  Future<Health> _getHealthInstance() async {
    if (_health == null || !_isConfigured.value) {
      await _initializeHealth();
    }
    return _health!;
  }

  Future<bool> isHealthConnectAvailable() async {
    try {
      final health = await _getHealthInstance();
      final status = await health.getHealthConnectSdkStatus();
      final isAvailable = status == HealthConnectSdkStatus.sdkAvailable;
      return isAvailable;
    } catch (e) {
      LoggerService.to.e('Error checking Health Connect availability: $e');
      return false;
    }
  }

  Future<Map<HealthDataType, bool>> getDetailedPermissionStatus() async {
    try {
      final health = await _getHealthInstance();
      final Map<HealthDataType, bool> status = {};

      for (final dataType in requiredDataTypes) {
        try {
          final hasPermission = await health.hasPermissions([dataType]);
          final isGranted = hasPermission == true;
          status[dataType] = isGranted;

          LoggerService.to.i(
            'Permission for $dataType: ${isGranted ? "GRANTED" : "DENIED"}',
          );
        } catch (e) {
          LoggerService.to.e('Error checking permission for $dataType: $e');
          status[dataType] = false;
        }
      }

      _permissionStatus.assignAll(status);
      return status;
    } catch (e) {
      LoggerService.to.e('Error getting detailed permission status: $e');
      return {};
    }
  }

  Future<bool> hasAllRequiredPermissions() async {
    try {
      if (!await isHealthConnectAvailable()) {
        return false;
      }

      final status = await getDetailedPermissionStatus();
      if (status.isEmpty) {
        return false;
      }

      final grantedPermissions = status.entries
          .where((e) => e.value)
          .map((e) => e.key)
          .toList();
      final deniedPermissions = status.entries
          .where((e) => !e.value)
          .map((e) => e.key)
          .toList();

      LoggerService.to.i('Granted permissions: $grantedPermissions');
      LoggerService.to.i('Denied permissions: $deniedPermissions');

      final hasAll = deniedPermissions.isEmpty;
      return hasAll;
    } catch (e) {
      LoggerService.to.e('Error checking all required permissions: $e');
      return false;
    }
  }

  Future<bool> requestAllPermissions() async {
    try {
      _isLoading.value = true;

      final isAvailable = await isHealthConnectAvailable();
      if (!isAvailable) {
        Get.snackbar(
          'Health Connect Required',
          'Install from Play Store',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 5),
        );
        return false;
      }

      final activityPermission = await Permission.activityRecognition.request();
      if (activityPermission != PermissionStatus.granted) {
        Get.snackbar(
          'Activity Permission',
          'Needed for fitness tracking',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 5),
        );
      }

      final initialStatus = await getDetailedPermissionStatus();
      final health = await _getHealthInstance();

      try {
        await health.requestAuthorization(
          requiredDataTypes,
          permissions: requiredPermissions,
        );
      } catch (e) {
        LoggerService.to.w('Permission request API failed: $e');
      }

      await Future.delayed(const Duration(milliseconds: 2500));
      final finalStatus = await getDetailedPermissionStatus();

      final newlyGranted = <HealthDataType>[];
      final stillDenied = <HealthDataType>[];

      for (final dataType in requiredDataTypes) {
        final wasGrantedBefore = initialStatus[dataType] ?? false;
        final isGrantedNow = finalStatus[dataType] ?? false;

        if (!wasGrantedBefore && isGrantedNow) {
          newlyGranted.add(dataType);
        } else if (!isGrantedNow) {
          stillDenied.add(dataType);
        }
      }

      final hasAllPermissions = stillDenied.isEmpty;

      if (hasAllPermissions) {
        Get.snackbar(
          'Ready',
          'All permissions granted',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 3),
        );
      } else {
        final deniedNames = stillDenied
            .map((type) {
              switch (type) {
                case HealthDataType.STEPS:
                  return 'Steps';
                case HealthDataType.TOTAL_CALORIES_BURNED:
                  return 'Total Calories';
                default:
                  return type.toString().split('.').last;
              }
            })
            .join(', ');

        Get.snackbar(
          'Permission Required',
          '$deniedNames permission needed',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 6),
        );
      }

      return hasAllPermissions;
    } catch (e) {
      LoggerService.to.e('Error during permission request process: $e');
      Get.snackbar(
        'Permission Error',
        'Please try again',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 5),
      );
      return false;
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> openHealthConnectSettings() async {
    try {
      final deniedPermissions = this.deniedPermissions;

      if (deniedPermissions.isEmpty) {
        Get.snackbar(
          'All Set',
          'Permissions already granted',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 3),
        );
        return;
      }

      Get.snackbar(
        'Manual Setup',
        'Open Health Connect and grant permissions',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 8),
      );
    } catch (e) {
      LoggerService.to.e('Error showing Health Connect settings guidance: $e');
      Get.snackbar(
        'Setup Required',
        'Open Health Connect to grant permissions',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 5),
      );
    }
  }

  Future<bool> hasPermissionFor(HealthDataType dataType) async {
    try {
      final health = await _getHealthInstance();
      final hasPermission = await health.hasPermissions([dataType]);
      final isGranted = hasPermission == true;
      return isGranted;
    } catch (e) {
      LoggerService.to.e('Error checking permission for $dataType: $e');
      return false;
    }
  }

  Future<void> refreshPermissionStatus() async {
    await getDetailedPermissionStatus();
  }
}
