import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:taskmanagement/core/errors/failures.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_event.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_state.dart';

import '../../../helpers/mock_task_repository.dart';
import '../../../helpers/test_task_data.dart';

void main() {
  group('TaskBloc', () {
    late TaskBloc taskBloc;
    late MockGetTasks mockGetTasks;
    late MockAddTask mockAddTask;
    late MockUpdateTask mockUpdateTask;
    late MockDeleteTask mockDeleteTask;
    late MockToggleTaskStatus mockToggleTaskStatus;

    setUp(() {
      mockGetTasks = MockGetTasks();
      mockAddTask = MockAddTask();
      mockUpdateTask = MockUpdateTask();
      mockDeleteTask = MockDeleteTask();
      mockToggleTaskStatus = MockToggleTaskStatus();

      taskBloc = TaskBloc(
        getTasks: mockGetTasks,
        addTask: mockAddTask,
        updateTask: mockUpdateTask,
        deleteTask: mockDeleteTask,
        toggleTaskStatus: mockToggleTaskStatus,
      );

      setUpFallbackValues();
    });

    tearDown(() {
      taskBloc.close();
    });

    group('Initial State', () {
      test('initial state is correct', () {
        expect(taskBloc.state.isLoading, false);
        expect(taskBloc.state.tasks.isEmpty, true);
        expect(taskBloc.state.errorMessage, isNull);
      });
    });

    group('LoadTasks', () {
      blocTest<TaskBloc, TaskState>(
        'emits loading then success when LoadTasks succeeds',
        build: () {
          when(() => mockGetTasks()).thenAnswer(
            (_) async => Right(tTaskList),
          );
          return taskBloc;
        },
        act: (bloc) => bloc.add(const LoadTasks()),
        expect: () => [
          isA<TaskState>().having((state) => state.isLoading, 'isLoading', true),
          isA<TaskState>()
              .having((state) => state.isLoading, 'isLoading', false)
              .having((state) => state.tasks.length, 'tasks count', 2),
        ],
        verify: (_) {
          verify(() => mockGetTasks()).called(1);
        },
      );

      blocTest<TaskBloc, TaskState>(
        'emits loading then error when LoadTasks fails',
        build: () {
          when(() => mockGetTasks()).thenAnswer(
            (_) async => Left(UnknownFailure(message: 'Failed to load')),
          );
          return taskBloc;
        },
        act: (bloc) => bloc.add(const LoadTasks()),
        expect: () => [
          isA<TaskState>().having((state) => state.isLoading, 'isLoading', true),
          isA<TaskState>()
              .having((state) => state.isLoading, 'isLoading', false)
              .having((state) => state.errorMessage, 'has error', isNotNull),
        ],
      );
    });

    group('AddTask', () {
      blocTest<TaskBloc, TaskState>(
        'successfully adds task and reloads',
        build: () {
          when(() => mockAddTask(any()))
              .thenAnswer((_) async => const Right(null));
          when(() => mockGetTasks())
              .thenAnswer((_) async => Right([testTaskEntity]));
          return taskBloc;
        },
        act: (bloc) => bloc.add(AddTaskEvent(testTaskEntity)),
        expect: () => [
          isA<TaskState>().having((state) => state.isLoading, 'loading start', true),
          isA<TaskState>()
              .having((state) => state.isLoading, 'loading end', false)
              .having((state) => state.tasks.length, 'has tasks', 1),
        ],
        verify: (_) {
          verify(() => mockAddTask(any())).called(1);
        },
      );

      blocTest<TaskBloc, TaskState>(
        'emits error when AddTask fails',
        build: () {
          when(() => mockAddTask(any()))
              .thenAnswer((_) async => Left(UnknownFailure(message: 'Add failed')));
          return taskBloc;
        },
        act: (bloc) => bloc.add(AddTaskEvent(testTaskEntity)),
        expect: () => [
          isA<TaskState>().having((state) => state.errorMessage, 'has error', 'Add failed'),
        ],
      );
    });

    group('UpdateTask', () {
      blocTest<TaskBloc, TaskState>(
        'successfully updates task in list',
        build: () {
          when(() => mockUpdateTask(any()))
              .thenAnswer((_) async => const Right(null));
          
          // First load some tasks
          taskBloc.emit(
            taskBloc.state.copyWith(tasks: [testTaskEntity, testTaskEntity2]),
          );
          
          return taskBloc;
        },
        act: (bloc) {
          final updatedTask = testTaskEntity.copyWith(title: 'Updated');
          bloc.add(UpdateTaskEvent(updatedTask));
        },
        expect: () => [
          isA<TaskState>()
              .having((state) => state.tasks[0].title, 'updated title', 'Updated'),
        ],
      );

      blocTest<TaskBloc, TaskState>(
        'emits error when UpdateTask fails',
        build: () {
          when(() => mockUpdateTask(any()))
              .thenAnswer((_) async => Left(UnknownFailure(message: 'Update failed')));
          taskBloc.emit(
            taskBloc.state.copyWith(tasks: [testTaskEntity]),
          );
          return taskBloc;
        },
        act: (bloc) => bloc.add(UpdateTaskEvent(testTaskEntity)),
        expect: () => [
          isA<TaskState>().having((state) => state.errorMessage, 'has error', 'Update failed'),
        ],
      );
    });

    group('DeleteTask', () {
      blocTest<TaskBloc, TaskState>(
        'successfully deletes task from list',
        build: () {
          when(() => mockDeleteTask(any()))
              .thenAnswer((_) async => const Right(null));
          taskBloc.emit(
            taskBloc.state.copyWith(tasks: [testTaskEntity, testTaskEntity2]),
          );
          return taskBloc;
        },
        act: (bloc) => bloc.add(DeleteTaskEvent('task-1')),
        expect: () => [
          isA<TaskState>().having((state) => state.tasks.length, 'deleted count', 1),
        ],
      );

      blocTest<TaskBloc, TaskState>(
        'emits error when DeleteTask fails',
        build: () {
          when(() => mockDeleteTask(any()))
              .thenAnswer((_) async => Left(UnknownFailure(message: 'Delete failed')));
          taskBloc.emit(
            taskBloc.state.copyWith(tasks: [testTaskEntity]),
          );
          return taskBloc;
        },
        act: (bloc) => bloc.add(DeleteTaskEvent('task-1')),
        expect: () => [
          isA<TaskState>().having((state) => state.errorMessage, 'has error', 'Delete failed'),
        ],
      );
    });

    group('FilterTasks', () {
      blocTest<TaskBloc, TaskState>(
        'filters tasks by pending status',
        build: () {
          taskBloc.emit(
            taskBloc.state.copyWith(tasks: [testTaskEntity, testTaskEntityCompleted]),
          );
          return taskBloc;
        },
        act: (bloc) => bloc.add(FilterTasksByStatusEvent(TaskStatusEntity.pending)),
        expect: () => [
          isA<TaskState>()
              .having((state) => state.selectedStatus, 'filter set', TaskStatusEntity.pending),
        ],
      );

      blocTest<TaskBloc, TaskState>(
        'filters tasks by high priority',
        build: () {
          taskBloc.emit(
            taskBloc.state.copyWith(tasks: [testTaskEntity, testTaskEntity2]),
          );
          return taskBloc;
        },
        act: (bloc) => bloc.add(FilterTasksByPriorityEvent(TaskPriorityEntity.high)),
        expect: () => [
          isA<TaskState>()
              .having((state) => state.selectedPriority, 'priority filter', TaskPriorityEntity.high),
        ],
      );
    });

    group('SearchTasks', () {
      blocTest<TaskBloc, TaskState>(
        'updates search query',
        build: () {
          taskBloc.emit(
            taskBloc.state.copyWith(tasks: [testTaskEntity, testTaskEntity2]),
          );
          return taskBloc;
        },
        act: (bloc) => bloc.add(const SearchTasksEvent('Test')),
        expect: () => [
          isA<TaskState>()
              .having((state) => state.searchQuery, 'search query', 'Test'),
        ],
      );
    });

    group('ToggleTaskStatus', () {
      blocTest<TaskBloc, TaskState>(
        'toggles task status',
        build: () {
          final completedTask = testTaskEntity.copyWith(
            status: TaskStatusEntity.completed,
          );
          when(() => mockToggleTaskStatus(any()))
              .thenAnswer((_) async => Right(completedTask));
          taskBloc.emit(
            taskBloc.state.copyWith(tasks: [testTaskEntity]),
          );
          return taskBloc;
        },
        act: (bloc) => bloc.add(ToggleTaskStatusEvent('task-1')),
        expect: () => [
          isA<TaskState>()
              .having((state) => state.tasks[0].status, 'status toggled', TaskStatusEntity.completed),
        ],
      );

      blocTest<TaskBloc, TaskState>(
        'emits error when toggle fails',
        build: () {
          when(() => mockToggleTaskStatus(any()))
              .thenAnswer((_) async => Left(UnknownFailure(message: 'Toggle failed')));
          taskBloc.emit(
            taskBloc.state.copyWith(tasks: [testTaskEntity]),
          );
          return taskBloc;
        },
        act: (bloc) => bloc.add(ToggleTaskStatusEvent('task-1')),
        expect: () => [
          isA<TaskState>().having((state) => state.errorMessage, 'has error', 'Toggle failed'),
        ],
      );
    });
  });
}
