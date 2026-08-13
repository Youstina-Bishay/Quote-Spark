import 'package:flutter/services.dart';
import 'package:quotespark_app/models/quote_model.dart';
import 'dart:convert';

class QuoteService {
  Future<List<QuoteModel>> getQuotes() async {
    // 1️⃣ Read the JSON file from assets as a String
    final jsonString = await rootBundle.loadString("assets/data/quote.json");
    // 2️⃣ Convert the JSON String into Dart data
    // Since our JSON is an array, the result will be a List<dynamic>
    final List<dynamic> jsonData = jsonDecode(jsonString);
    // 3️⃣ Loop through every item in the JSON List
    // and convert each Map into a QuoteModel object
    final quotes = jsonData.map((json) {
      // 4️⃣ Convert one JSON Map into a QuoteModel
      return QuoteModel.fromJson(json);
    }).toList();

    return quotes;
  }
}
