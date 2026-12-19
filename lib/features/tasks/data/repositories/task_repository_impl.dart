import 'package:dartz/dartz.dart' hide Task;
import 'package:taskmanagement/core/errors/exceptions.dart';
import 'package:taskmanagement/core/errors/failures.dart';
import 'package:taskmanagement/features/tasks/data/datasources/task_local_data_source.dart';
import 'package:taskmanagement/features/tasks/data/models/task_model.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';
import 'package:taskmanagement/features/tasks/domain/repositories/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource localDataSource;

  TaskRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Task>>> getTasks() async {
    try {
      final taskModels = await localDataSource.getAllTasks();
      final tasks = taskModels.map((model) => model.toEntity()).toList();
      return Right(tasks);
    } on CacheException catch (e) {
      return Left(CacheFailure(
        message: e.message,
        code: e.code,
      ));
    } catch (e) {
      return Left(UnknownFailure(
        message: 'An unexpected error occurred',
        code: 'UNKNOWN_ERROR',
      ));
    }
  }

  @override
  Future<Either<Failure, void>> addTask(Task task) async {
    try {
      final taskModel = TaskModel.fromEntity(task);
      await localDataSource.addTask(taskModel);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(
        message: e.message,
        code: e.code,
      ));
    } catch (e) {
      return Left(UnknownFailure(
        message: 'Failed to add task',
        code: 'ADD_TASK_ERROR',
      ));
    }
  }

  @override
  Future<Either<Failure, void>> updateTask(Task task) async {
    try {
      final taskModel = TaskModel.fromEntity(task);
      await localDataSource.updateTask(taskModel);
      return const Right(null);
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(
        message: e.message,
        code: e.code,
      ));
    } on CacheException catch (e) {
      return Left(CacheFailure(
        message: e.message,
        code: e.code,
      ));
    } catch (e) {
      return Left(UnknownFailure(
        message: 'Failed to update task',
        code: 'UPDATE_TASK_ERROR',
      ));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTask(String id) async {
    try {
      await localDataSource.deleteTask(id);
      return const Right(null);
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(
        message: e.message,
        code: e.code,
      ));
    } on CacheException catch (e) {
      return Left(CacheFailure(
        message: e.message,
        code: e.code,
      ));
    } catch (e) {
      return Left(UnknownFailure(
        message: 'Failed to delete task',
        code: 'DELETE_TASK_ERROR',
      ));
    }
  }

  @override
  Future<Either<Failure, Task>> toggleTaskStatus(String id) async {
    try {
      final taskModel = await localDataSource.getTaskById(id);
      final task = taskModel.toEntity();

      // Toggle status
      final newStatus = task.status == TaskStatusEntity.pending
          ? TaskStatusEntity.completed
          : TaskStatusEntity.pending;

      final updatedTask = task.copyWith(
        status: newStatus,
        completedAt: newStatus == TaskStatusEntity.completed
            ? DateTime.now()
            : null,
      );

      final updatedModel = TaskModel.fromEntity(updatedTask);
      await localDataSource.updateTask(updatedModel);

      return Right(updatedTask);
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(
        message: e.message,
        code: e.code,
      ));
    } on CacheException catch (e) {
      return Left(CacheFailure(
        message: e.message,
        code: e.code,
      ));
    } catch (e) {
      return Left(UnknownFailure(
        message: 'Failed to toggle task status',
        code: 'TOGGLE_STATUS_ERROR',
      ));
    }
  }

  @override
  Future<Either<Failure, TaskStatistics>> getTaskStatistics() async {
    try {
      final taskModels = await localDataSource.getAllTasks();
      final tasks = taskModels.map((model) => model.toEntity()).toList();

      final totalTasks = tasks.length;
      final completedTasks = tasks.where((t) => t.isCompleted).length;
      final pendingTasks = tasks.where((t) => !t.isCompleted).length;
      final overdueTasks = tasks.where((t) => t.isOverdue).length;

      final statistics = TaskStatistics(
        totalTasks: totalTasks,
        completedTasks: completedTasks,
        pendingTasks: pendingTasks,
        overdueTasks: overdueTasks,
      );

      return Right(statistics);
    } on CacheException catch (e) {
      return Left(CacheFailure(
        message: e.message,
        code: e.code,
      ));
    } catch (e) {
      return Left(UnknownFailure(
        message: 'Failed to get task statistics',
        code: 'GET_STATISTICS_ERROR',
      ));
    }
  }
}
