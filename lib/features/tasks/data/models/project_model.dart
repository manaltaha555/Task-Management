import 'package:task_manager/features/tasks/data/models/status.dart';
import 'package:task_manager/features/tasks/domain/entities/project_entity.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'task_model.dart';

part 'project_model.g.dart';

@HiveType(typeId: 2)
class ProjectModel extends HiveObject {
  @HiveField(0)
  final int? id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final int userId;

  @HiveField(4)
  final Status status;

  @HiveField(5)
  final List<TaskModel> tasks;

  ProjectModel({
    this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.userId,
    required this.tasks,
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'] as int?,
      title: json['title'] as String,
      description: json['description'] as String,
      status: Status.fromJson(json['status'] as String),
      userId: json['userId'] as int,
      tasks: json['tasks'] != null ?(json['tasks'] as List<dynamic>)
          .map((item) => TaskModel.fromJson(item as Map<String, dynamic>))
          .toList() : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'status': status.toJson(),
      'userId': userId,
      'tasks': tasks.map((task) => task.toJson()).toList(),
    };
  }

  ProjectModel copyWith({
    int? id,
    String? title,
    String? description,
    Status? status,
    int? userId,
    List<TaskModel>? tasks,
  }) {
    return ProjectModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      userId: userId ?? this.userId,
      tasks: tasks ?? this.tasks,
    );
  }

  ProjectEntity toEntity() {
    return ProjectEntity(
      id: id,
      title: title,
      description: description,
      status: status,
      userId: userId,
      tasks: tasks.map((task) => task.toEntity()).toList(),
    );
  }

  factory ProjectModel.fromEntity(ProjectEntity entity) {
    return ProjectModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      status: entity.status,
      userId: entity.userId,
      tasks: entity.tasks.map(TaskModel.fromEntity).toList(),
    );
  }
}
