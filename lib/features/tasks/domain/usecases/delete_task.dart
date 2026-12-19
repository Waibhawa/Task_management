import 'package:dartz/dartz.dart' hide Task;
import 'package:taskmanagement/core/errors/failures.dart';
import 'package:taskmanagement/features/tasks/domain/repositories/task_repository.dart';

class DeleteTask {
  final TaskRepository repository;

  DeleteTask(this.repository);

  Future<Either<Failure, void>> call(String taskId) async {
    return await repository.deleteTask(taskId);
  }
}
