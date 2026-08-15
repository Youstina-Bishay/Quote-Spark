import 'package:flutter/material.dart';
import 'package:quotespark_app/services/quote_service.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';

Future<void> main() async {
  runApp(const QuoteSparkApp());
}

class QuoteSparkApp extends StatelessWidget {
  const QuoteSparkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuoteSpark',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}
