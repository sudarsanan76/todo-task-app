class Task {
  final String id;
  String title;
  bool isCompleted;

  Task({required this.id, required this.title, this.isCompleted = false});

  // Convert Firebase Map to Task object
  factory Task.fromMap(String id, Map<dynamic, dynamic> map) {
    return Task(
      id: id,
      title: map['title'] ?? '',
      isCompleted: map['isCompleted'] ?? false,
    );
  }

  // Convert Task object to Map for Firebase
  Map<String, dynamic> toMap() {
    return {'title': title, 'isCompleted': isCompleted};
  }
}
