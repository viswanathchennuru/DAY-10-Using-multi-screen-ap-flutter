import 'package:flutter/material.dart';
import 'models/task_manager.dart';
import 'screens/add_task_screen.dart';
import 'screens/task_detail_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/main_nav.dart';

void main() {
  runApp(const StudentTaskManagerApp());
}

class StudentTaskManagerApp extends StatelessWidget {
  const StudentTaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    final manager = TaskManager();

    return TaskProvider(
      manager: manager,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Student Task Manager',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          scaffoldBackgroundColor: Colors.indigo[50],
          useMaterial3: true,
          appBarTheme: const AppBarTheme(centerTitle: true, elevation: 2),
          bottomNavigationBarTheme: BottomNavigationBarThemeData(
            selectedItemColor: Colors.indigo[700],
            unselectedItemColor: Colors.grey[600],
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
        home: const MainNav(),
        routes: {
          '/add': (context) => const AddTaskScreen(),
          '/detail': (context) => const TaskDetailScreen(),
          '/profile': (context) => const ProfileScreen(),
        },
      ),
    );
  }
}

class TaskProvider extends InheritedNotifier<TaskManager> {
  const TaskProvider({
    super.key,
    required TaskManager manager,
    required Widget child,
  }) : super(notifier: manager, child: child);

  static TaskManager of(BuildContext context) {
    final provider = context.dependOnInheritedWidgetOfExactType<TaskProvider>();
    assert(provider != null, 'No TaskProvider found in context');
    return provider!.notifier!;
  }
}
