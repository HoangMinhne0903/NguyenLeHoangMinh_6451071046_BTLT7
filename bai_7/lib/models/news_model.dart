class NewsModel {
  final String id;
  final String title;
  final String body;
  final String author;
  final String category;
  final String createdAt;

  NewsModel({
    required this.id,
    required this.title,
    required this.body,
    required this.author,
    required this.category,
    required this.createdAt,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? 'No title',
      body: json['body']?.toString() ?? '',
      author: json['author']?.toString() ?? 'Unknown',
      category: json['category']?.toString() ?? 'General',
      createdAt: json['createdAt']?.toString() ?? '',
    );
  }
}