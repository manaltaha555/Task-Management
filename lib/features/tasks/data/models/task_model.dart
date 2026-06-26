import 'package:hive_ce_flutter/adapters.dart';
import 'package:task_manager/features/tasks/data/models/priority.dart';
import 'package:task_manager/features/tasks/data/models/status.dart';
import '../../domain/entities/task_entity.dart';

part 'task_model.g.dart';

@HiveType(typeId: 1)
class TaskModel extends HiveObject {
  @HiveField(0)
  final int? id;

  @HiveField(1)
  final int projectId;

  @HiveField(2)
  final String title;

  @HiveField(3)
  final Status status;

  @HiveField(4)
  final Priority priority;

  TaskModel({
    this.id,
    required this.projectId,
    required this.title,
    required this.status,
    required this.priority,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as int?,
      projectId: json['projectId'] as int,
      title: json['title'] as String,
      status: Status.fromJson(json['status'] as String),
      priority: Priority.fromJson(json['priority'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'projectId': projectId,
      'title': title,
      'status': status.toJson(),
      'priority': priority.toJson(),
    };
  }

  TaskModel copyWith({
    int? id,
    int? projectId,
    String? title,
    Status? status,
    Priority? priority,
  }) {
    return TaskModel(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      title: title ?? this.title,
      status: status ?? this.status,
      priority: priority ?? this.priority,
    );
  }

  TaskEntity toEntity() {
    return TaskEntity(
      id: id,
      projectId: projectId,
      title: title,
      status: status,
      priority: priority,
    );
  }

  factory TaskModel.fromEntity(TaskEntity entity) {
    return TaskModel(
      id: entity.id,
      projectId: entity.projectId,
      title: entity.title,
      status: entity.status,
      priority: entity.priority,
    );
  }
}