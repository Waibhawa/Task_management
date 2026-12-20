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
        'emits [loading, success] when LoadTasks succeeds',
        build: () {
          when(() => mockGetTasks()).thenAnswer(
            (_) async => Right(tTaskList),
          );
          return taskBloc;
        },
        act: (bloc) => bloc.add(const LoadTasks()),
        expect: () => [
          isA<TaskState>()
              .having((state) => state.isLoading, 'isLoading', true),
          isA<TaskState>()
              .having((state) => state.isLoading, 'isLoading', false)
              .having((state) => state.tasks.length, 'tasks length', 2)
              .having((state) => state.tasks[0].title, 'first task title',
                  'Test Task'),
        ],
        verify: (_) {
          verify(() => mockGetTasks()).called(1);
        },
      );

      blocTest<TaskBloc, TaskState>(
        'emits [loading, error] when LoadTasks fails',
        build: () {
          when(() => mockGetTasks()).thenAnswer(
            (_) async => Left(UnknownFailure(message: 'Failed to load tasks')),
          );
          return taskBloc;
        },
        act: (bloc) => bloc.add(const LoadTasks()),
        expect: () => [
          isA<TaskState>()
              .having((state) => state.isLoading, 'isLoading', true),
          isA<TaskState>()
              .having((state) => state.isLoading, 'isLoading', false)
              .having(
                (state) => state.errorMessage,
                'errorMessage',
                'Failed to load tasks',
              ),
        ],
      );
    });

    group('AddTask', () {
      blocTest<TaskBloc, TaskState>(
        'emits success when AddTask succeeds',
        build: () {
          when(() => mockAddTask(any()))
              .thenAnswer((_) async => const Right(null));
          when(() => mockGetTasks())
              .thenAnswer((_) async => Right([testTaskEntity, testTaskEntity2]));
          return taskBloc;
        },
        act: (bloc) {
          bloc.add(const LoadTasks());
          bloc.add(AddTaskEvent(testTaskEntity));
        },
        expect: () => [
          isA<TaskState>().having((state) => state.isLoading, 'isLoading', true),
          isA<TaskState>().having((state) => state.tasks.length, 'tasks', 2),
          isA<TaskState>().having((state) => state.tasks.length, 'tasks', 2),
        ],
      );

      blocTest<TaskBloc, TaskState>(
        'emits error when AddTask fails',
        build: () {
          when(() => mockAddTask(any()))
              .thenAnswer((_) async => Left(UnknownFailure(message: 'Add failed')));
          when(() => mockGetTasks())
              .thenAnswer((_) async => Right(tTaskList));
          return taskBloc;
        },
        act: (bloc) {
          bloc.add(const LoadTasks());
          bloc.add(AddTaskEvent(testTaskEntity));
        },
        expect: () => [
          isA<TaskState>(),
          isA<TaskState>(),
        ],
      );
    });

    group('UpdateTask', () {
      blocTest<TaskBloc, TaskState>(
        'emits success when UpdateTask succeeds',
        build: () {
          when(() => mockGetTasks())
              .thenAnswer((_) async => Right(tTaskList));
          when(() => mockUpdateTask(any()))
              .thenAnswer((_) async => const Right(null));
          return taskBloc;
        },
        act: (bloc) {
          bloc.add(const LoadTasks());
          final updatedTask = testTaskEntity.copyWith(title: 'Updated Title');
          bloc.add(UpdateTaskEvent(updatedTask));
        },
        expect: () => [
          isA<TaskState>(),
          isA<TaskState>().having(
            (state) => state.tasks[0].title,
            'updated title',
            'Updated Title',
          ),
        ],
      );
    });

    group('DeleteTask', () {
      blocTest<TaskBloc, TaskState>(
        'emits success when DeleteTask succeeds',
        build: () {
          when(() => mockGetTasks())
              .thenAnswer((_) async => Right(tTaskList));
          when(() => mockDeleteTask(any()))
              .thenAnswer((_) async => const Right(null));
          return taskBloc;
        },
        act: (bloc) {
          bloc.add(const LoadTasks());
          bloc.add(DeleteTaskEvent('task-1'));
        },
        expect: () => [
          isA<TaskState>().having((state) => state.tasks.length, 'length', 2),
          isA<TaskState>()
              .having((state) => state.tasks.length, 'deleted length', 1),
        ],
      );
    });

    group('FilterTasks', () {
      blocTest<TaskBloc, TaskState>(
        'filters tasks by pending status',
        build: () {
          when(() => mockGetTasks())
              .thenAnswer((_) async => Right(tTaskList));
          return taskBloc;
        },
        act: (bloc) {
          bloc.add(const LoadTasks());
          bloc.add(FilterTasksByStatusEvent(TaskStatusEntity.pending));
        },
        expect: () => [
          isA<TaskState>(),
          isA<TaskState>()
              .having((state) => state.filteredTasks.length, 'length', 2),
        ],
      );

      blocTest<TaskBloc, TaskState>(
        'filters tasks by high priority',
        build: () {
          when(() => mockGetTasks())
              .thenAnswer((_) async => Right(tTaskList));
          return taskBloc;
        },
        act: (bloc) {
          bloc.add(const LoadTasks());
          bloc.add(FilterTasksByPriorityEvent(TaskPriorityEntity.high));
        },
        expect: () => [
          isA<TaskState>(),
          isA<TaskState>()
              .having((state) => state.filteredTasks.length, 'length', 1),
        ],
      );
    });

    group('SearchTasks', () {
      blocTest<TaskBloc, TaskState>(
        'filters tasks by title search',
        build: () {
          when(() => mockGetTasks())
              .thenAnswer((_) async => Right(tTaskList));
          return taskBloc;
        },
        act: (bloc) {
          bloc.add(const LoadTasks());
          bloc.add(SearchTasksEvent('Test Task'));
        },
        expect: () => [
          isA<TaskState>(),
          isA<TaskState>()
              .having((state) => state.filteredTasks.length, 'length', 1)
              .having((state) => state.filteredTasks[0].title, 'title', 'Test Task'),
        ],
      );
    });

    group('ToggleTaskStatus', () {
      blocTest<TaskBloc, TaskState>(
        'marks task as completed',
        build: () {
          when(() => mockGetTasks())
              .thenAnswer((_) async => Right(tTaskList));
          when(() => mockToggleTaskStatus(any()))
              .thenAnswer((_) async => Right(testTaskEntityCompleted));
          return taskBloc;
        },
        act: (bloc) {
          bloc.add(const LoadTasks());
          bloc.add(ToggleTaskStatusEvent('task-1'));
        },
        expect: () => [
          isA<TaskState>(),
          isA<TaskState>()
              .having(
                (state) => state.tasks[0].status,
                'status',
                TaskStatusEntity.completed,
              ),
        ],
      );
    });
  });
}
