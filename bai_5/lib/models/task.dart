class Task {
  final String id;
  final String name;
  final bool isDone;
  final String createdAt;

  Task({
    required this.id,
    required this.name,
    required this.isDone,
    required this.createdAt,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      isDone: json['isDone'] == true || json['isDone'] == 'true',
      createdAt: json['createdAt']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'isDone': isDone,
      'createdAt': createdAt,
    };
  }
}