import 'package:flutter/material.dart';
import 'models/auther_model.dart';
import 'models/category_model.dart';
import 'models/quote_model.dart';

class AppData {
  static final quotes = [
    QuoteModel(
      id: '1',
      text: 'It does not matter how slowly you go as long as you do not stop.',
      author: 'Confucius',
      category: 'Motivation',
      isFavorite: false,
    ),
    QuoteModel(
      id: '2',
      text: 'The only way to do great work is to love what you do.',
      author: 'Steve Jobs',
      category: 'Success',
      isFavorite: false,
    ),
    QuoteModel(
      id: '3',
      text: 'Believe you can and you are halfway there.',
      author: 'Theodore Roosevelt',
      category: 'Motivation',
      isFavorite: false,
    ),
    QuoteModel(
      id: '4',
      text: 'Success is not final, failure is not fatal.',
      author: 'Winston Churchill',
      category: 'Success',
      isFavorite: false,
    ),
    QuoteModel(
      id: '5',
      text: 'The future depends on what you do today.',
      author: 'Mahatma Gandhi',
      category: 'Life',
      isFavorite: false,
    ),
  ];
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
