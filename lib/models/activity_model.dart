class ActivityModel {
  final int id;
  final String title;
  final String description;
  final String type;
  final DateTime timestamp;
  final int duration;
  final int calories;

  ActivityModel({
    required this.id,
    required this.title,
     required this.description, required this.type, required this.timestamp, required this.duration, required this.calories,
  });

  factory ActivityModel.fromJson(Map<String, dynamic> json) {
    return ActivityModel(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['body'] ?? json['description'] ?? '',
      type: _getActivityType(json['id']),
      timestamp: DateTime.now().subtract(Duration(days: json['id'] % 7)),
      duration: (20 + (json['id'] % 60)).toInt(),
      calories: (100 + (json['id'] % 300)).toInt(),
    );
  }

  static String _getActivityType(int id) {
    final types = ['Running', 'Walking', 'Cycling', 'Yoga', 'Swimming'];
    return types[id % types.length];
  }
}