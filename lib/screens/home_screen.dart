import 'package:flutter/material.dart';
import '../main.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final manager = TaskProvider.of(context);
    final tasks = manager.tasks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Task Manager'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () =>
                Navigator.pushNamed(context, '/profile', arguments: null),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final t = tasks[index];
          return Dismissible(
            key: ValueKey(t.id),
            background: Container(
              color: Colors.redAccent,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 16),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            secondaryBackground: Container(
              color: Colors.redAccent,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 16),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (_) => manager.removeTask(t.id),
            child: ListTile(
              title: Text(
                t.title,
                style: TextStyle(
                  decoration: t.isDone ? TextDecoration.lineThrough : null,
                ),
              ),
              subtitle: Text(
                '${t.student} — ${t.dueDate != null ? t.dueDate!.toLocal().toString().split(' ').first : 'No due date'}',
              ),
              leading: Checkbox(
                value: t.isDone,
                onChanged: (v) {
                  t.isDone = v ?? false;
                  manager.updateTask(t);
                },
              ),
              onTap: () =>
                  Navigator.pushNamed(context, '/detail', arguments: t.id),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/add'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
