# How to Run Tests

## Before Running Tests

```bash
cd c:\flutter\taskmanagement
flutter clean
flutter pub get
```

---

## 1. Run All Tests

```bash
flutter test
```

This runs all tests and shows the results.

**Output:**
- ✓ Passed tests
- ✗ Failed tests
- Total time taken
- Summary at the end

---

## 2. Run Tests with Verbose Output

```bash
flutter test --verbose
```

Shows detailed information about each test as it runs.

---

## 3. Run Only Bloc Tests

```bash
flutter test test/features/tasks/bloc/task_bloc_test.dart
```

Runs Bloc tests:
- LoadTasks
- AddTask
- UpdateTask
- DeleteTask
- ToggleTaskStatus
- FilterTasks
- SearchTasks

---

## 4. Run Only Repository Tests

```bash
flutter test test/features/tasks/repositories/task_repository_impl_test.dart
```

Runs Repository tests:
- getTasks (success, empty, error)
- addTask (success, failure)
- updateTask (success, failure)
- deleteTask (success, failure)
- toggleTaskStatus (success, failure)
- Exception handling

---

## 5. Run Only Widget Tests

### All Widget Tests
```bash
flutter test test/features/tasks/widgets/
```

Runs all widget tests.

### TaskListPage Tests Only
```bash
flutter test test/features/tasks/widgets/task_list_page_test.dart
```

### TaskForm Tests Only
```bash
flutter test test/features/tasks/widgets/task_form_test.dart
```

### DeleteConfirmationDialog Tests Only
```bash
flutter test test/features/tasks/widgets/delete_confirmation_dialog_test.dart
```

---

## 6. Run Tests by Name

### Run specific test group
```bash
flutter test --name "LoadTasks"
```

### Run specific single test
```bash
flutter test --name "initial state is correct"
```

### Run tests containing text
```bash
flutter test --name "AddTask"
```

---

## 7. Run Tests and Stop on First Failure

```bash
flutter test --fail-fast
```

Stops testing as soon as one test fails.

---

## 8. Run Tests with Coverage Report

```bash
flutter test --coverage
```

Generates `coverage/lcov.info` file showing test coverage.

---

## 9. Quick Test Command Summary

| Task | Command |
|------|---------|
| All tests | `flutter test` |
| Verbose | `flutter test --verbose` |
| Bloc tests | `flutter test test/features/tasks/bloc/task_bloc_test.dart` |
| Repository tests | `flutter test test/features/tasks/repositories/task_repository_impl_test.dart` |
| Widget tests | `flutter test test/features/tasks/widgets/` |
| TaskListPage | `flutter test test/features/tasks/widgets/task_list_page_test.dart` |
| TaskForm | `flutter test test/features/tasks/widgets/task_form_test.dart` |
| DeleteDialog | `flutter test test/features/tasks/widgets/delete_confirmation_dialog_test.dart` |
| Specific test | `flutter test --name "test name"` |
| Stop on failure | `flutter test --fail-fast` |
| Coverage | `flutter test --coverage` |

---

## Test Results

When you run tests, you will see:

```
✓ TaskBloc LoadTasks emits [loading, success] when LoadTasks succeeds
✓ TaskBloc LoadTasks emits [loading, error] when LoadTasks fails
✓ TaskBloc AddTask emits success when AddTask succeeds
...
00:04 +40: All tests passed!
```

**Green ✓** = Test passed
**Red ✗** = Test failed

---

## If Tests Fail

### 1. Check if you installed dependencies
```bash
flutter pub get
```

### 2. Check for syntax errors
```bash
dart analyze test/
```

### 3. Clean and try again
```bash
flutter clean
flutter pub get
flutter test
```

### 4. Run with verbose to see what failed
```bash
flutter test --verbose
```

---

## Test Files

```
test/
├── features/
│   └── tasks/
│       ├── bloc/
│       │   └── task_bloc_test.dart (10 tests)
│       ├── repositories/
│       │   └── task_repository_impl_test.dart (9 tests)
│       └── widgets/
│           ├── task_list_page_test.dart (7 tests)
│           ├── task_form_test.dart (7 tests)
│           └── delete_confirmation_dialog_test.dart (7 tests)
└── helpers/
    ├── mock_task_repository.dart
    └── test_task_data.dart
```

**Total: 40+ tests**

---

## Expected Test Results

- **Bloc Tests (10)**: Should all pass ✓
- **Repository Tests (9)**: Should all pass ✓
- **Widget Tests (21)**: Should all pass ✓

**Total Expected: 40+ passing tests**

---

## Common Issues and Solutions

| Issue | Solution |
|-------|----------|
| "No tests found" | Check file path, make sure you're in project directory |
| Import errors | Run `flutter pub get` |
| Tests won't compile | Run `dart analyze test/` to find errors |
| Tests running slowly | Use `flutter test --fail-fast` to stop early |
| Need to see details | Add `--verbose` flag |

---

## Notes

- Tests use mock objects, so they don't use real data
- Tests run in memory and don't affect your app
- All tests are independent and can run in any order
- Widget tests simulate user interactions (taps, typing, etc.)
- Tests should complete in about 10 seconds total
