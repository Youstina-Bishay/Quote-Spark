class QuoteEntity {
  final String id;
  final String text;
  final String author;
  final String category;
  bool isFavorite;

  QuoteEntity({
    required this.id,
    required this.text,
    required this.author,
    required this.category,
    this.isFavorite = false,
  });
}