import 'dart:async';

import 'package:drift/drift.dart' hide isNotNull;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamelife/src/data/local/app_database.dart';
import 'package:gamelife/src/features/tasks/domain/repositories/task_repository_interface.dart';
import 'package:gamelife/src/features/tasks/presentation/providers/task_providers.dart';
import 'package:gamelife/src/features/tasks/presentation/screens/tasks_screen.dart';
import 'package:mocktail/mocktail.dart';

class MockTaskRepository extends Mock implements TaskRepositoryInterface {}

// Fake wrapper to satisfy generic constraints if needed, or simply use registerFallbackValue
class FakeTasksCompanion extends Fake implements TasksCompanion {}
class FakeTaskEntriesCompanion extends Fake implements TaskEntriesCompanion {}

void main() {
  setUpAll(() {
    registerFallbackValue(FakeTasksCompanion());
    registerFallbackValue(FakeTaskEntriesCompanion());
  });

  testWidgets('TasksScreen shows tasks from repository', (tester) async {
    final mockRepository = MockTaskRepository();
    
    final tasks = [
      const Task(
        id: 1, 
        title: 'Test Task 1', 
        color: 0xFF000000, 
        icon: 'star', 
        targetCount: 1, 
        type: 0, 
        isArchived: false,
      ),
    ];
    
    // Normalize date handling in test might be tricky without fixing the provider date,
    // but the screen watches `currentDayEntriesProvider` which uses `selectedDateProvider` (default now).
    // The query simply asks for entries.
    final entries = <TaskEntry>[
       TaskEntry(id: 1, taskId: 1, date: DateTime.now(), value: null, count: 0),
    ];

    when(() => mockRepository.watchAllTasks()).thenAnswer((_) => Stream.value(tasks));
    when(() => mockRepository.watchEntriesForDate(any())).thenAnswer((_) => Stream.value(entries));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          taskRepositoryProvider.overrideWithValue(mockRepository),
        ],
        child: const MaterialApp(home: TasksScreen()),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Test Task 1'), findsOneWidget);
    // TaskItem shows progress or completion. 0/1 means it shows "0/1"
    expect(find.text('0/1'), findsOneWidget);
  });

  testWidgets('Tap on task item calls insertOrUpdateEntry (completion)', (tester) async {
     final mockRepository = MockTaskRepository();
    
    final tasks = [
      const Task(
        id: 1, 
        title: 'Click Me', 
        color: 0xFF000000, 
        icon: 'star', 
        targetCount: 1, 
        type: 0, 
        isArchived: false,
      ),
    ];
    
    final entries = <TaskEntry>[
       TaskEntry(id: 1, taskId: 1, date: DateTime.now(), value: null, count: 0),
    ];

    when(() => mockRepository.watchAllTasks()).thenAnswer((_) => Stream.value(tasks));
    when(() => mockRepository.watchEntriesForDate(any())).thenAnswer((_) => Stream.value(entries));
    when(() => mockRepository.insertOrUpdateEntry(any())).thenAnswer((_) async {});

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          taskRepositoryProvider.overrideWithValue(mockRepository),
        ],
        child: const MaterialApp(home: TasksScreen()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Click Me'));
    // No pumpAndSettle needed strictly for the verify, but usually good practice.
    
    verify(() => mockRepository.insertOrUpdateEntry(any())).called(1);
  });
}
