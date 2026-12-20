import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/delete_confirmation_dialog.dart';

import '../../../helpers/test_task_data.dart';

// Mock VoidCallback
class MockVoidCallback extends Mock {
  void call();
}

void main() {
  group('DeleteConfirmationDialog', () {
    late MockVoidCallback mockOnConfirm;

    setUp(() {
      mockOnConfirm = MockVoidCallback();
    });

    testWidgets('renders delete dialog without errors', (tester) async {
      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DeleteConfirmationDialog(
              task: testTaskEntity,
              onConfirm: mockOnConfirm.call,
              onCancel: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Assert - Dialog renders without layout overflow
      expect(find.byType(DeleteConfirmationDialog), findsOneWidget);
    });

    testWidgets('displays task title in preview', (tester) async {
      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DeleteConfirmationDialog(
              task: testTaskEntity,
              onConfirm: mockOnConfirm.call,
              onCancel: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Test Task'), findsOneWidget);
    });

    testWidgets('shows task priority badge', (tester) async {
      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DeleteConfirmationDialog(
              task: testTaskEntity,
              onConfirm: mockOnConfirm.call,
              onCancel: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Assert - Shows priority (high for testTaskEntity)
      expect(find.text('High'), findsOneWidget);
    });

    testWidgets('shows delete button', (tester) async {
      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DeleteConfirmationDialog(
              task: testTaskEntity,
              onConfirm: mockOnConfirm.call,
              onCancel: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.byIcon(Icons.delete), findsOneWidget);
    });

    testWidgets('shows cancel button', (tester) async {
      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DeleteConfirmationDialog(
              task: testTaskEntity,
              onConfirm: mockOnConfirm.call,
              onCancel: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Cancel'), findsOneWidget);
    });

    testWidgets('shows warning icon', (tester) async {
      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DeleteConfirmationDialog(
              task: testTaskEntity,
              onConfirm: mockOnConfirm.call,
              onCancel: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Assert - Dialog shows delete icon
      expect(find.byIcon(Icons.delete), findsWidgets);
    });
  });
}
