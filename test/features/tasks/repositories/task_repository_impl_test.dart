import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:taskmanagement/core/errors/failures.dart';
import 'package:taskmanagement/features/tasks/data/repositories/task_repository_impl.dart';

import '../../../helpers/mock_task_repository.dart';
import '../../../helpers/test_task_data.dart';

void main() {
  group('TaskRepositoryImpl', () {
    late TaskRepositoryImpl repository;
    late MockTaskLocalDataSource mockDataSource;

    setUp(() {
      mockDataSource = MockTaskLocalDataSource();
      repository = TaskRepositoryImpl(localDataSource: mockDataSource);
      setUpFallbackValues();
    });

    group('getTasks', () {
      test('should return Right<List<Task>> when get tasks succeeds', () async {
        // Arrange
        when(() => mockDataSource.getAllTasks()).thenAnswer((_) async => tTaskModelList);

        // Act
        final result = await repository.getTasks();

        // Assert
        expect(result.isRight(), true);
        result.fold(
          (failure) => fail('Should return Right'),
          (tasks) {
            expect(tasks.length, 2);
            expect(tasks[0].title, 'Test Task');
            expect(tasks[1].title, 'Another Task');
          },
        );

        // Verify
        verify(() => mockDataSource.getAllTasks()).called(1);
        verifyNoMoreInteractions(mockDataSource);
      });

      test('should return Right<Empty List> when no tasks exist', () async {
        // Arrange
        when(() => mockDataSource.getAllTasks()).thenAnswer((_) async => []);

        // Act
        final result = await repository.getTasks();

        // Assert
        expect(result.isRight(), true);
        result.fold(
          (failure) => fail('Should return Right'),
          (tasks) => expect(tasks.isEmpty, true),
        );
      });

      test('should return Left<Failure> when getTasks throws exception', () async {
        // Arrange
        when(() => mockDataSource.getAllTasks())
            .thenThrow(Exception('Storage error'));

        // Act
        final result = await repository.getTasks();

        // Assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) {
            expect(failure, isA<Failure>());
          },
          (success) => fail('Should return Left'),
        );
      });
    });

    group('addTask', () {
      test('should return Right<void> when addTask succeeds', () async {
        // Arrange
        when(() => mockDataSource.addTask(any()))
            .thenAnswer((_) async => Future.value());

        // Act
        final result = await repository.addTask(testTaskEntity);

        // Assert
        expect(result.isRight(), true);

        // Verify
        verify(() => mockDataSource.addTask(any())).called(1);
      });

      test('should return Left<Failure> when addTask fails', () async {
        // Arrange
        when(() => mockDataSource.addTask(any()))
            .thenThrow(Exception('Failed to add task'));

        // Act
        final result = await repository.addTask(testTaskEntity);

        // Assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) => expect(failure.message, contains('Failed to add task')),
          (success) => fail('Should return Left'),
        );
      });
    });

    group('updateTask', () {
      test('should return Right<void> when updateTask succeeds', () async {
        // Arrange
        when(() => mockDataSource.updateTask(any()))
            .thenAnswer((_) async => Future.value());

        // Act
        final result = await repository.updateTask(testTaskEntity);

        // Assert
        expect(result.isRight(), true);

        // Verify
        verify(() => mockDataSource.updateTask(any())).called(1);
      });

      test('should return Left<Failure> when updateTask fails', () async {
        // Arrange
        when(() => mockDataSource.updateTask(any()))
            .thenThrow(Exception('Failed to update task'));

        // Act
        final result = await repository.updateTask(testTaskEntity);

        // Assert
        expect(result.isLeft(), true);
      });
    });

    group('deleteTask', () {
      test('should return Right<void> when deleteTask succeeds', () async {
        // Arrange
        when(() => mockDataSource.deleteTask(any()))
            .thenAnswer((_) async => Future.value());

        // Act
        final result = await repository.deleteTask('task-1');

        // Assert
        expect(result.isRight(), true);

        // Verify
        verify(() => mockDataSource.deleteTask('task-1')).called(1);
      });

      test('should return Left<Failure> when deleteTask fails', () async {
        // Arrange
        when(() => mockDataSource.deleteTask(any()))
            .thenThrow(Exception('Failed to delete task'));

        // Act
        final result = await repository.deleteTask('task-1');

        // Assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) => expect(failure.message, contains('Failed to delete task')),
          (success) => fail('Should return Left'),
        );
      });
    });

    group('toggleTaskStatus', () {
      test('should return Right<Task> when toggleTaskStatus succeeds', () async {
        // Arrange
        when(() => mockDataSource.getTaskById(any()))
            .thenAnswer((_) async => testTaskModel);
        when(() => mockDataSource.updateTask(any()))
            .thenAnswer((_) async => Future.value());

        // Act
        final result = await repository.toggleTaskStatus('task-1');

        // Assert
        expect(result.isRight(), true);
      });

      test('should return Left<Failure> when toggleTaskStatus fails', () async {
        // Arrange
        when(() => mockDataSource.getTaskById(any()))
            .thenThrow(Exception('Failed to toggle status'));

        // Act
        final result = await repository.toggleTaskStatus('task-1');

        // Assert
        expect(result.isLeft(), true);
      });
    });

    group('Exception Handling', () {
      test('should handle HiveError and return Failure', () async {
        // Arrange
        when(() => mockDataSource.getAllTasks())
            .thenThrow(Exception('Hive error'));

        // Act
        final result = await repository.getTasks();

        // Assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) => expect(failure, isA<Failure>()),
          (success) => fail('Should return Failure'),
        );
      });
    });
  });
}
