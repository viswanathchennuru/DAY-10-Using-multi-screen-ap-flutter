import 'package:flutter/material.dart';
import 'models/task.dart';
import 'screens/add_task_screen.dart';
import 'screens/home_screen.dart';
import 'screens/task_detail_screen.dart';

void main() {
  runApp(const StudentTaskManagerApp());
}

class StudentTaskManagerApp extends StatefulWidget {
  const StudentTaskManagerApp({super.key});

  @override
  State<StudentTaskManagerApp> createState() => _StudentTaskManagerAppState();
}

class _StudentTaskManagerAppState extends State<StudentTaskManagerApp> {
  final List<Task> _tasks = [
    Task(
      id: 'task-1',
      title: 'Math revision',
      description: 'Review algebra exercises for tomorrow',
      subject: 'Math',
      dueDate: DateTime.now().add(const Duration(days: 1)),
      priority: TaskPriority.high,
    ),
    Task(
      id: 'task-2',
      title: 'Science report',
      description: 'Write the volcano lab conclusion',
      subject: 'Science',
      dueDate: DateTime.now().add(const Duration(days: 3)),
      priority: TaskPriority.medium,
    ),
  ];

  void _addTask(Task task) {
    setState(() {
      _tasks.add(task);
    });
  }

  void _updateTask(Task updatedTask) {
    setState(() {
      final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
      if (index != -1) {
        _tasks[index] = updatedTask;
      }
    });
  }

  void _deleteTask(String id) {
    setState(() {
      _tasks.removeWhere((task) => task.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Task Manager',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        scaffoldBackgroundColor: Colors.indigo[50],
        appBarTheme: const AppBarTheme(centerTitle: true, elevation: 2),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
      home: HomeScreen(tasks: _tasks, onUpdateTask: _updateTask),
      onGenerateRoute: (settings) {
        if (settings.name == AddTaskScreen.routeName) {
          return MaterialPageRoute(
            builder: (_) => AddTaskScreen(onCreateTask: _addTask),
          );
        }
        if (settings.name == TaskDetailScreen.routeName) {
          final args = settings.arguments as Task;
          return MaterialPageRoute(
            builder: (_) => TaskDetailScreen(
              task: args,
              onUpdateTask: _updateTask,
              onDeleteTask: _deleteTask,
            ),
          );
        }
        return null;
      },
    );
  }
}
