class NewsArticle {
  final String title;
  final String source;
  final String? imageUrl;

  NewsArticle({required this.title, required this.source, this.imageUrl});

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      title: json['title'] ?? 'No title',
      source: json['source']?['name'] ?? 'Unknown',
      imageUrl: json['urlToImage'],
    );
  }
}
