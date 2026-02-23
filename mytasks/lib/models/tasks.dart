class Task {
  String title;
  String userName;
  DateTime createdAt;
  DateTime? dueDate;
  bool isDone;

  Task({
    required this.title,
    required this.userName,
    required this.createdAt,
    this.dueDate,
    this.isDone = false,
  });
}
