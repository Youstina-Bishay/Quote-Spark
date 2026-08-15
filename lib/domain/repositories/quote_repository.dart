//
import '../entities/quote_entity.dart';

abstract class QuoteRepository{
  Future<List<QuoteEntity>> getQuotes();
  Future<QuoteEntity> getDailyQuote();
}

