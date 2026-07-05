class Record {
  String userName;
  String title;
  String description;
  DateTime createdAt;
  DateTime dueDate;
  bool isDone;

  Record({
    required this.userName,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.dueDate,
    this.isDone = false,
  });
}
