import 'package:equatable/equatable.dart';

enum TaskPriorityEntity { high, medium, low }

enum TaskStatusEntity { pending, completed }

class Task extends Equatable {
  final String id;
  final String title;
  final String description;
  final TaskPriorityEntity priority;
  final TaskStatusEntity status;
  final DateTime dueDate;
  final DateTime createdAt;
  final DateTime? completedAt;

  const Task({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.status,
    required this.dueDate,
    required this.createdAt,
    this.completedAt,
  });

  /// Check if task is overdue
  bool get isOverdue {
    return status == TaskStatusEntity.pending && DateTime.now().isAfter(dueDate);
  }

  /// Check if task is completed
  bool get isCompleted => status == TaskStatusEntity.completed;

  /// Copy with method for immutability
  Task copyWith({
    String? id,
    String? title,
    String? description,
    TaskPriorityEntity? priority,
    TaskStatusEntity? status,
    DateTime? dueDate,
    DateTime? createdAt,
    DateTime? completedAt,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      dueDate: dueDate ?? this.dueDate,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        priority,
        status,
        dueDate,
        createdAt,
        completedAt,
      ];
}
