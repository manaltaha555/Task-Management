import 'package:task_manager/features/tasks/data/models/status.dart';

import 'task_entity.dart';

class ProjectEntity {
  final int? id;
  final String title;
  final String description;
  final Status status;
  final int userId;
  final List<TaskEntity> tasks;

  ProjectEntity({
    this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.userId,
    required this.tasks,
  });
}
