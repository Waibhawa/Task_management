import 'package:dartz/dartz.dart' hide Task;
import 'package:taskmanagement/core/errors/failures.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';
import 'package:taskmanagement/features/tasks/domain/repositories/task_repository.dart';

class ToggleTaskStatus {
  final TaskRepository repository;

  ToggleTaskStatus(this.repository);

  Future<Either<Failure, Task>> call(String taskId) async {
    return await repository.toggleTaskStatus(taskId);
  }
}
