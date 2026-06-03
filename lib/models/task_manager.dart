import 'dart:collection';
import 'package:flutter/foundation.dart';
import 'task.dart';

class TaskManager extends ChangeNotifier {
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Math homework',
      description: 'Complete algebra worksheet',
      student: 'Alice',
      dueDate: DateTime.now().add(const Duration(days: 1)),
    ),
    Task(
      id: '2',
      title: 'Science project',
      description: 'Prepare volcano model',
      student: 'Bob',
      dueDate: DateTime.now().add(const Duration(days: 5)),
    ),
  ];

  UnmodifiableListView<Task> get tasks => UnmodifiableListView(_tasks);

  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  void updateTask(Task task) {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
      notifyListeners();
    }
  }

  void removeTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  Task? getById(String id) {
    try {
      return _tasks.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }
}
