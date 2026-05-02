class Article {
  final String id;
  final String title;
  final String category;
  final String content;
  final String summary;
  final String author;
  final int readTimeMinutes;
  final DateTime publishedDate;
  bool isBookmarked;
  double readProgress; // 0.0 to 1.0

  Article({
    required this.id,
    required this.title,
    required this.category,
    required this.content,
    required this.summary,
    this.author = 'Mental Health Team',
    this.readTimeMinutes = 5,
    DateTime? publishedDate,
    this.isBookmarked = false,
    this.readProgress = 0.0,
  }) : publishedDate = publishedDate ?? DateTime.now();

  Article copyWith({
    bool? isBookmarked,
    double? readProgress,
  }) {
    return Article(
      id: id,
      title: title,
      category: category,
      content: content,
      summary: summary,
      author: author,
      readTimeMinutes: readTimeMinutes,
      publishedDate: publishedDate,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      readProgress: readProgress ?? this.readProgress,
    );
  }
}
