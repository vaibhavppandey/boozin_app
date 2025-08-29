class HealthData {
  final int steps;
  final double calories;
  final DateTime lastUpdated;

  const HealthData({
    required this.steps,
    required this.calories,
    required this.lastUpdated,
  });

  HealthData copyWith({int? steps, double? calories, DateTime? lastUpdated}) {
    return HealthData(
      steps: steps ?? this.steps,
      calories: calories ?? this.calories,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  static final HealthData empty = HealthData(
    steps: 0,
    calories: 0.0,
    lastUpdated: DateTime.fromMillisecondsSinceEpoch(0),
  );
}

class FitnessGoals {
  final int dailySteps;
  final double dailyCalories;

  const FitnessGoals({this.dailySteps = 10000, this.dailyCalories = 500.0});

  FitnessGoals copyWith({int? dailySteps, double? dailyCalories}) {
    return FitnessGoals(
      dailySteps: dailySteps ?? this.dailySteps,
      dailyCalories: dailyCalories ?? this.dailyCalories,
    );
  }
}

class FitnessProgress {
  final HealthData data;
  final FitnessGoals goals;

  const FitnessProgress({required this.data, required this.goals});

  double get stepsProgress => (data.steps / goals.dailySteps).clamp(0.0, 1.0);
  double get caloriesProgress =>
      (data.calories / goals.dailyCalories).clamp(0.0, 1.0);

  String get formattedSteps {
    if (data.steps >= 1000) {
      return '${(data.steps / 1000).toStringAsFixed(1)}k';
    }
    return data.steps.toString();
  }

  String get formattedCalories => data.calories.toStringAsFixed(0);
  String get formattedStepsGoal => goals.dailySteps.toString();
  String get formattedCaloriesGoal => goals.dailyCalories.toStringAsFixed(0);
}
