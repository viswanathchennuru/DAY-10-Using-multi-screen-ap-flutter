class Task {
  final String id;
  String title;
  String description;
  String student;
  DateTime? dueDate;
  bool isDone;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.student = 'Unknown',
    this.dueDate,
    this.isDone = false,
  });
}
