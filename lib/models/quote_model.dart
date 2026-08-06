class QuoteModel {
  final String id;
  final String text;
  final String author;
  final String category;
  bool isFavorite;

  QuoteModel({
    required this.id,
    required this.text,
    required this.author,
    required this.category,
    this.isFavorite = false,
  });
}

class CategoryModel {
  final String name;
  final String icon; // اسم الأيقونة من Icons عن طريق IconData مباشرة في الداتا
  final int colorIndex;

  CategoryModel({
    required this.name,
    required this.icon,
    required this.colorIndex,
  });
}

class AuthorModel {
  final String name;
  final String quote;
  final String imageUrl;

  AuthorModel({required this.name, required this.quote, required this.imageUrl});
}
