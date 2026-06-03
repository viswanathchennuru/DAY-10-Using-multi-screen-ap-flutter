import 'package:flutter/material.dart';
import '../main.dart';

class TaskDetailScreen extends StatelessWidget {
  const TaskDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final id = ModalRoute.of(context)!.settings.arguments as String?;
    final manager = TaskProvider.of(context);
    final task = id != null ? manager.getById(id) : null;

    if (task == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Task')),
        body: const Center(child: Text('Task not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(task.title)),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Student: ${task.student}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Due: ${task.dueDate != null ? task.dueDate!.toLocal().toString().split(' ').first : 'No due date'}',
            ),
            const SizedBox(height: 12),
            Text(task.description),
            const Spacer(),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    task.isDone = !task.isDone;
                    manager.updateTask(task);
                  },
                  icon: Icon(task.isDone ? Icons.undo : Icons.check),
                  label: Text(task.isDone ? 'Mark Undone' : 'Mark Done'),
                ),
                const SizedBox(width: 12),
                OutlinedButton.icon(
                  onPressed: () {
                    manager.removeTask(task.id);
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.delete),
                  label: const Text('Delete'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
