class Task {
  int? id;
  String title;
  String description;

  Task({this.id, required this.title, required this.description});

  factory Task.fromRow(List<dynamic> row) => Task(
    id: row[0] as int,
    title: row[1] as String,
    description: row[2] as String,
  );
}
