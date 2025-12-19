class Article {
  final String title;
  final String link;
  final String source;
  final DateTime publishedAt;
  final String? image;
  Article({
    required this.title,
    required this.link,
    required this.source,
    required this.publishedAt,
    this.image,
  });
}
