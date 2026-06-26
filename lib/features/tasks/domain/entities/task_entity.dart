import 'package:task_manager/features/tasks/data/models/priority.dart';
import 'package:task_manager/features/tasks/data/models/status.dart';

class TaskEntity {
  final int? id;
  final int projectId;
  final String title;
  final Status status;
  final Priority priority;

  TaskEntity({
    this.id,
    required this.projectId,
    required this.priority,
    required this.title,
    required this.status,
  });
}
