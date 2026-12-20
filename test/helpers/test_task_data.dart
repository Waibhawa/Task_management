import 'package:taskmanagement/features/tasks/domain/entities/task.dart';
import 'package:taskmanagement/features/tasks/data/models/task_model.dart';

/// Test fixtures for Task data
final testTaskEntity = Task(
  id: 'task-1',
  title: 'Test Task',
  description: 'Test Description',
  priority: TaskPriorityEntity.high,
  status: TaskStatusEntity.pending,
  dueDate: DateTime(2024, 12, 31),
  createdAt: DateTime(2024, 12, 20),
  completedAt: null,
);

final testTaskEntity2 = Task(
  id: 'task-2',
  title: 'Another Task',
  description: 'Another Description',
  priority: TaskPriorityEntity.medium,
  status: TaskStatusEntity.pending,
  dueDate: DateTime(2024, 12, 25),
  createdAt: DateTime(2024, 12, 20),
  completedAt: null,
);

final testTaskEntityCompleted = Task(
  id: 'task-3',
  title: 'Completed Task',
  description: 'This is completed',
  priority: TaskPriorityEntity.low,
  status: TaskStatusEntity.completed,
  dueDate: DateTime(2024, 12, 20),
  createdAt: DateTime(2024, 12, 15),
  completedAt: DateTime(2024, 12, 20),
);

final testTaskModel = TaskModel(
  id: 'task-1',
  title: 'Test Task',
  description: 'Test Description',
  priority: 2, // high: 0=low, 1=medium, 2=high
  status: 0, // pending: 0=pending, 1=completed
  dueDate: DateTime(2024, 12, 31),
  createdAt: DateTime(2024, 12, 20),
  completedAt: null,
);

final testTaskModel2 = TaskModel(
  id: 'task-2',
  title: 'Another Task',
  description: 'Another Description',
  priority: 1, // medium
  status: 0, // pending
  dueDate: DateTime(2024, 12, 25),
  createdAt: DateTime(2024, 12, 20),
  completedAt: null,
);

final testTaskModelCompleted = TaskModel(
  id: 'task-3',
  title: 'Completed Task',
  description: 'This is completed',
  priority: 0, // low
  status: 1, // completed
  dueDate: DateTime(2024, 12, 20),
  createdAt: DateTime(2024, 12, 15),
  completedAt: DateTime(2024, 12, 20),
);

final tTaskList = [testTaskEntity, testTaskEntity2];
final tTaskModelList = [testTaskModel, testTaskModel2];
