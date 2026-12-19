import 'package:hive/hive.dart';
import 'package:taskmanagement/core/errors/exceptions.dart';
import 'package:taskmanagement/features/tasks/data/models/task_model.dart';

abstract class TaskLocalDataSource {
  /// Get all tasks from local storage
  Future<List<TaskModel>> getAllTasks();

  /// Get task by ID
  Future<TaskModel> getTaskById(String id);

  /// Add a new task
  Future<void> addTask(TaskModel task);

  /// Update existing task
  Future<void> updateTask(TaskModel task);

  /// Delete task by ID
  Future<void> deleteTask(String id);

  /// Delete all tasks
  Future<void> deleteAllTasks();
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  final Box<TaskModel> taskBox;

  TaskLocalDataSourceImpl({required this.taskBox});

  @override
  Future<List<TaskModel>> getAllTasks() async {
    try {
      final tasks = taskBox.values.toList();
      return tasks;
    } catch (e) {
      throw CacheException(
        message: 'Failed to get all tasks',
        code: 'GET_ALL_TASKS_ERROR',
      );
    }
  }

  @override
  Future<TaskModel> getTaskById(String id) async {
    try {
      final task = taskBox.get(id);
      if (task == null) {
        throw NotFoundException(
          message: 'Task with id $id not found',
          code: 'TASK_NOT_FOUND',
        );
      }
      return task;
    } catch (e) {
      if (e is NotFoundException) rethrow;
      throw CacheException(
        message: 'Failed to get task by id',
        code: 'GET_TASK_BY_ID_ERROR',
      );
    }
  }

  @override
  Future<void> addTask(TaskModel task) async {
    try {
      await taskBox.put(task.id, task);
    } catch (e) {
      throw CacheException(
        message: 'Failed to add task',
        code: 'ADD_TASK_ERROR',
      );
    }
  }

  @override
  Future<void> updateTask(TaskModel task) async {
    try {
      if (!taskBox.containsKey(task.id)) {
        throw NotFoundException(
          message: 'Task with id ${task.id} not found',
          code: 'TASK_NOT_FOUND',
        );
      }
      await taskBox.put(task.id, task);
    } catch (e) {
      if (e is NotFoundException) rethrow;
      throw CacheException(
        message: 'Failed to update task',
        code: 'UPDATE_TASK_ERROR',
      );
    }
  }

  @override
  Future<void> deleteTask(String id) async {
    try {
      if (!taskBox.containsKey(id)) {
        throw NotFoundException(
          message: 'Task with id $id not found',
          code: 'TASK_NOT_FOUND',
        );
      }
      await taskBox.delete(id);
    } catch (e) {
      if (e is NotFoundException) rethrow;
      throw CacheException(
        message: 'Failed to delete task',
        code: 'DELETE_TASK_ERROR',
      );
    }
  }

  @override
  Future<void> deleteAllTasks() async {
    try {
      await taskBox.clear();
    } catch (e) {
      throw CacheException(
        message: 'Failed to delete all tasks',
        code: 'DELETE_ALL_TASKS_ERROR',
      );
    }
  }
}
