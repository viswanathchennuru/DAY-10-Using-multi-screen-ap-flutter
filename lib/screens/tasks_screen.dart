import 'package:flutter/material.dart';
import 'home_screen.dart';

/// Simple wrapper to expose the existing HomeScreen as the "Tasks" tab.
class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) => const HomeScreen();
}
