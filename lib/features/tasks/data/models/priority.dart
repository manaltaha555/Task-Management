import 'package:hive_ce/hive.dart';

part 'priority.g.dart';

@HiveType(typeId: 3)
enum Priority {
  @HiveField(0)
  high,

  @HiveField(1)
  medium,

  @HiveField(2)
  low;

  String get value {
    switch (this) {
      case Priority.high:
        return 'High';
      case Priority.medium:
        return 'Medium';
      case Priority.low:
        return 'Low';
    }
  }

  String toJson() => value;

  static Priority fromString(String value) {
    switch (value.trim()) {
      case 'High':
      case 'high':
        return Priority.high;
      case 'Medium':
      case 'medium' :
        return Priority.medium;
      case 'Low':
      case 'low':
        return Priority.low;
      default:
        throw ArgumentError('Invalid priority value: $value');
    }
  }

  static Priority fromJson(String value) => fromString(value);
}