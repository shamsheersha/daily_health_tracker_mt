class HealthDataModel {
  final String date;
  final int steps;
  final double calories;
  final int activeMinutes;

  HealthDataModel({
    required this.date,
    required this.steps,
    required this.calories,
    required this.activeMinutes,
  });

  factory HealthDataModel.fromJson(Map<String, dynamic> json) {
    return HealthDataModel(
      date: json['date'],
      steps: json['steps'],
      calories: (json['calories'] ?? 0).toDouble(),
      activeMinutes: json['activeMinutes'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'steps': steps,
      'calories': calories,
      'activeMinutes': activeMinutes,
    };
  }
}
