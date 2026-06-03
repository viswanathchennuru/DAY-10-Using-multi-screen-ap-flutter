enum TaskPriority { high, medium, low }

extension TaskPriorityLabel on TaskPriority {
  String get label {
    switch (this) {
      case TaskPriority.high:
        return 'High';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.low:
        return 'Low';
    }
  }
}

class Task {
  final String id;
  final String title;
  final String description;
  final String subject;
  final DateTime? dueDate;
  final TaskPriority priority;
  final bool isCompleted;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.subject = 'General',
    this.dueDate,
    this.priority = TaskPriority.medium,
    this.isCompleted = false,
  });

  Task copyWith({
    String? title,
    String? description,
    String? subject,
    DateTime? dueDate,
    TaskPriority? priority,
    bool? isCompleted,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      subject: subject ?? this.subject,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  String get dueDateLabel {
    if (dueDate == null) return 'No due date';
    return '${dueDate!.year}-${dueDate!.month.toString().padLeft(2, '0')}-${dueDate!.day.toString().padLeft(2, '0')}';
  }
}
