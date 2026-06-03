import 'package:flutter/material.dart';
import '../main.dart';
import '_profile_helpers.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final manager = TaskProvider.of(context);
    final all = manager.tasks;

    // Build a map of student -> task count
    final Map<String, int> students = {};
    for (var t in all) {
      students[t.student] = (students[t.student] ?? 0) + 1;
    }

    final entries = students.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Scaffold(
      appBar: AppBar(title: const Text('Students')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: entries.isEmpty
            ? Center(
                child: Text(
                  'No students yet',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              )
            : ListView.builder(
                itemCount: entries.length,
                itemBuilder: (context, index) {
                  final name = entries[index].key;
                  final count = entries[index].value;
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    elevation: 2,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.primaryContainer,
                        foregroundColor: Theme.of(
                          context,
                        ).colorScheme.onPrimaryContainer,
                        child: Text(
                          initials(name),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      title: Text(
                        name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text('$count tasks'),
                      trailing: IconButton(
                        icon: const Icon(Icons.open_in_new),
                        onPressed: () => _showStudentTasks(context, name),
                      ),
                      onTap: () => _showStudentTasks(context, name),
                    ),
                  );
                },
              ),
      ),
    );
  }

  void _showStudentTasks(BuildContext context, String student) {
    final manager = TaskProvider.of(context);
    final tasks = manager.tasks.where((t) => t.student == student).toList();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('$student tasks'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: tasks.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, i) {
              final t = tasks[i];
              final due = t.dueDate != null
                  ? t.dueDate!.toLocal().toString().split(' ').first
                  : 'No due date';
              return ListTile(
                title: Text(t.title),
                subtitle: Text(due),
                trailing: t.isDone
                    ? const Icon(Icons.check_circle, color: Colors.green)
                    : null,
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
