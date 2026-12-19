import 'package:dartz/dartz.dart' hide Task;
import 'package:taskmanagement/core/errors/failures.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';

abstract class TaskRepository {
  /// Get all tasks
  Future<Either<Failure, List<Task>>> getTasks();

  /// Add a new task
  Future<Either<Failure, void>> addTask(Task task);

  /// Update existing task
  Future<Either<Failure, void>> updateTask(Task task);

  /// Delete task by ID
  Future<Either<Failure, void>> deleteTask(String id);

  /// Toggle task status (pending <-> completed)
  Future<Either<Failure, Task>> toggleTaskStatus(String id);

  /// Get task statistics
  Future<Either<Failure, TaskStatistics>> getTaskStatistics();
}

class TaskStatistics {
  final int totalTasks;
  final int pendingTasks;
  final int completedTasks;
  final int overdueTasks;

  TaskStatistics({
    required this.totalTasks,
    required this.pendingTasks,
    required this.completedTasks,
    required this.overdueTasks,
  });

  int get completionRate =>
      totalTasks == 0 ? 0 : ((completedTasks / totalTasks) * 100).toInt();
}
