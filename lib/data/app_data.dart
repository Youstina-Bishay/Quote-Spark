import 'package:flutter/material.dart';
import '../models/quote_model.dart';

class AppData {
  static final dailyQuote = QuoteModel(
    id: 'daily1',
    text: 'The best way to predict the future is to create it.',
    author: 'Peter Drucker',
    category: 'Motivation',
  );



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
