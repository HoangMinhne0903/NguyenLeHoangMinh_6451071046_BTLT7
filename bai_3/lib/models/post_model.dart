class PostModel {
  final String? id;
  final String title;
  final String body;

  PostModel({
    this.id,
    required this.title,
    required this.body,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'body': body,
    };
  }

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id']?.toString(),
      title: json['title'] ?? '',
      body: json['body'] ?? '',
    );
  }

  @override
  String toString() {
    return 'PostModel{id: $id, title: $title, body: $body}';
  }
}