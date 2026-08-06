import 'package:flutter/material.dart';
import '../models/quote_model.dart';

class AppData {
  static final dailyQuote = QuoteModel(
    id: 'daily1',
    text: 'The best way to predict the future is to create it.',
    author: 'Peter Drucker',
    category: 'Motivation',
  );

  static final List<QuoteModel> quotes = [
    QuoteModel(
      id: '1',
      text: 'It does not matter how slowly you go as long as you do not stop.',
      author: 'Confucius',
      category: 'Motivation',
      isFavorite: true,
    ),
    QuoteModel(
      id: '2',
      text: 'The only way to do great work is to love what you do.',
      author: 'Steve Jobs',
      category: 'Success',
      isFavorite: true,
    ),
    QuoteModel(
      id: '3',
      text: "Believe you can and you're halfway there.",
      author: 'Theodore Roosevelt',
      category: 'Life',
      isFavorite: true,
    ),
    QuoteModel(
      id: '4',
      text: "Don't watch the clock; do what it does. Keep going.",
      author: 'Sam Levenson',
      category: 'Motivation',
      isFavorite: true,
    ),
    QuoteModel(
      id: '5',
      text: 'Success is not final, failure is not fatal: it is the courage to continue that counts.',
      author: 'Winston Churchill',
      category: 'Success',
      isFavorite: true,
    ),
  ];

  static final List<CategoryModel> categories = [
    CategoryModel(name: 'Motivation', icon: 'rocket', colorIndex: 0),
    CategoryModel(name: 'Success', icon: 'trophy', colorIndex: 1),
    CategoryModel(name: 'Life', icon: 'leaf', colorIndex: 2),
    CategoryModel(name: 'Business', icon: 'briefcase', colorIndex: 3),
  ];

  static IconData iconFor(String name) {
    switch (name) {
      case 'rocket':
        return Icons.rocket_launch;
      case 'trophy':
        return Icons.emoji_events;
      case 'leaf':
        return Icons.eco;
      case 'briefcase':
        return Icons.work_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  static final List<AuthorModel> authors = [
    AuthorModel(
      name: 'Albert Einstein',
      quote: 'The important thing is to never stop questioning.',
      imageUrl: ""
    ),
    AuthorModel(
      name: 'Oscar Wilde',
      quote: 'Be yourself; everyone else is already taken.',
        imageUrl: ""
    ),
    AuthorModel(
      name: 'Maya Angelou',
      quote: 'You may not control all the events that happen to you.',
        imageUrl: ""
    ),
  ];
}
