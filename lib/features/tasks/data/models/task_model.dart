import 'package:hive/hive.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';

part 'task_model.g.dart';

@HiveType(typeId: 0)
class TaskModel extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String title;

  @HiveField(2)
  late String description;

  @HiveField(3)
  late int priority; // 0: low, 1: medium, 2: high

  @HiveField(4)
  late int status; // 0: pending, 1: completed

  @HiveField(5)
  late DateTime dueDate;

  @HiveField(6)
  late DateTime createdAt;

  @HiveField(7)
  late DateTime? completedAt;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.status,
    required this.dueDate,
    required this.createdAt,
    this.completedAt,
  });

  /// Convert TaskModel to Task entity
  Task toEntity() {
    return Task(
      id: id,
      title: title,
      description: description,
      priority: _getPriorityFromInt(priority),
      status: _getStatusFromInt(status),
      dueDate: dueDate,
      createdAt: createdAt,
      completedAt: completedAt,
    );
  }

  /// Convert Task entity to TaskModel
  factory TaskModel.fromEntity(Task task) {
    return TaskModel(
      id: task.id,
      title: task.title,
      description: task.description,
      priority: _getPriorityInt(task.priority),
      status: _getStatusInt(task.status),
      dueDate: task.dueDate,
      createdAt: task.createdAt,
      completedAt: task.completedAt,
    );
  }

  /// Convert JSON to TaskModel
  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      priority: json['priority'] as int,
      status: json['status'] as int,
      dueDate: DateTime.parse(json['dueDate'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
    );
  }

  /// Convert TaskModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'priority': priority,
      'status': status,
      'dueDate': dueDate.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
    };
  }

  /// Helper to convert priority int to enum
  static TaskPriorityEntity _getPriorityFromInt(int value) {
    switch (value) {
      case 0:
        return TaskPriorityEntity.low;
      case 1:
        return TaskPriorityEntity.medium;
      case 2:
        return TaskPriorityEntity.high;
      default:
        return TaskPriorityEntity.low;
    }
  }

  /// Helper to convert priority enum to int
  static int _getPriorityInt(TaskPriorityEntity priority) {
    switch (priority) {
      case TaskPriorityEntity.low:
        return 0;
      case TaskPriorityEntity.medium:
        return 1;
      case TaskPriorityEntity.high:
        return 2;
    }
  }

  /// Helper to convert status int to enum
  static TaskStatusEntity _getStatusFromInt(int value) {
    switch (value) {
      case 0:
        return TaskStatusEntity.pending;
      case 1:
        return TaskStatusEntity.completed;
      default:
        return TaskStatusEntity.pending;
    }
  }

  /// Helper to convert status enum to int
  static int _getStatusInt(TaskStatusEntity status) {
    switch (status) {
      case TaskStatusEntity.pending:
        return 0;
      case TaskStatusEntity.completed:
        return 1;
    }
  }
}
