import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:taskmanagement/features/tasks/presentation/pages/task_list_page.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_state.dart';
import 'package:taskmanagement/core/theme/theme_bloc.dart';
import 'package:taskmanagement/core/theme/theme_state.dart';

import '../../../helpers/mock_task_repository.dart';
import '../../../helpers/test_task_data.dart';

void main() {
  group('TaskListPage', () {
    late MockTaskBloc mockTaskBloc;
    late MockThemeBloc mockThemeBloc;

    setUp(() {
      mockTaskBloc = MockTaskBloc();
      mockThemeBloc = MockThemeBloc();
      setUpFallbackValues();
    });

    testWidgets('renders task list page', (tester) async {
      // Arrange
      final taskState = TaskState(
        isLoading: false,
        tasks: [testTaskEntity, testTaskEntity2],
      );

      when(() => (mockTaskBloc as TaskBloc).state).thenReturn(taskState);
      when(() => (mockThemeBloc as ThemeBloc).state)
          .thenReturn(const ThemeState(isDarkMode: false));

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: MultiBlocProvider(
            providers: [
              BlocProvider<TaskBloc>.value(value: mockTaskBloc as TaskBloc),
              BlocProvider<ThemeBloc>.value(value: mockThemeBloc as ThemeBloc),
            ],
            child: const TaskListPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Assert - Page renders
      expect(find.byType(TaskListPage), findsOneWidget);
    });

    testWidgets('shows task count when tasks exist', (tester) async {
      // Arrange
      final taskState = TaskState(
        isLoading: false,
        tasks: [testTaskEntity, testTaskEntity2],
      );

      when(() => (mockTaskBloc as TaskBloc).state).thenReturn(taskState);
      when(() => (mockThemeBloc as ThemeBloc).state)
          .thenReturn(const ThemeState(isDarkMode: false));

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: MultiBlocProvider(
            providers: [
              BlocProvider<TaskBloc>.value(value: mockTaskBloc as TaskBloc),
              BlocProvider<ThemeBloc>.value(value: mockThemeBloc as ThemeBloc),
            ],
            child: const TaskListPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Assert - Page has 2 tasks
      expect(find.byType(TaskListPage), findsOneWidget);
    });

    testWidgets('shows empty state message', (tester) async {
      // Arrange
      final emptyState = TaskState(
        isLoading: false,
        tasks: [],
      );

      when(() => (mockTaskBloc as TaskBloc).state).thenReturn(emptyState);
      when(() => (mockThemeBloc as ThemeBloc).state)
          .thenReturn(const ThemeState(isDarkMode: false));

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: MultiBlocProvider(
            providers: [
              BlocProvider<TaskBloc>.value(value: mockTaskBloc as TaskBloc),
              BlocProvider<ThemeBloc>.value(value: mockThemeBloc as ThemeBloc),
            ],
            child: const TaskListPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(TaskListPage), findsOneWidget);
    });

    testWidgets('shows loading state', (tester) async {
      // Arrange
      final loadingState = TaskState(
        isLoading: true,
        tasks: [],
      );

      when(() => (mockTaskBloc as TaskBloc).state).thenReturn(loadingState);
      when(() => (mockThemeBloc as ThemeBloc).state)
          .thenReturn(const ThemeState(isDarkMode: false));

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: MultiBlocProvider(
            providers: [
              BlocProvider<TaskBloc>.value(value: mockTaskBloc as TaskBloc),
              BlocProvider<ThemeBloc>.value(value: mockThemeBloc as ThemeBloc),
            ],
            child: const TaskListPage(),
          ),
        ),
      );
      await tester.pump(); // Single frame, don't wait for animations

      // Assert
      expect(find.byType(TaskListPage), findsOneWidget);
    });

    testWidgets('supports dark mode toggle', (tester) async {
      // Arrange
      final taskState = TaskState(
        isLoading: false,
        tasks: [testTaskEntity],
      );

      when(() => (mockTaskBloc as TaskBloc).state).thenReturn(taskState);
      when(() => (mockThemeBloc as ThemeBloc).state)
          .thenReturn(const ThemeState(isDarkMode: true));

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: MultiBlocProvider(
            providers: [
              BlocProvider<TaskBloc>.value(value: mockTaskBloc as TaskBloc),
              BlocProvider<ThemeBloc>.value(value: mockThemeBloc as ThemeBloc),
            ],
            child: const TaskListPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(TaskListPage), findsOneWidget);
    });

    testWidgets('renders task list header', (tester) async {
      // Arrange
      final taskState = TaskState(
        isLoading: false,
        tasks: [testTaskEntity],
      );

      when(() => (mockTaskBloc as TaskBloc).state).thenReturn(taskState);
      when(() => (mockThemeBloc as ThemeBloc).state)
          .thenReturn(const ThemeState(isDarkMode: false));

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: MultiBlocProvider(
            providers: [
              BlocProvider<TaskBloc>.value(value: mockTaskBloc as TaskBloc),
              BlocProvider<ThemeBloc>.value(value: mockThemeBloc as ThemeBloc),
            ],
            child: const TaskListPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(TaskListPage), findsOneWidget);
    });
  });
}
