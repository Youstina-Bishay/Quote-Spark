import 'package:quotespark_app/domain/entities/quote_entity.dart';
import 'package:quotespark_app/domain/repositories/quote_repository.dart';

import '../dataSources/quote_local_data_source.dart';

class QuoteRepositoryImpl implements QuoteRepository {
  final QuoteLocalDataSource dataSource;

  QuoteRepositoryImpl(this.dataSource);

  @override
  Future<List<QuoteEntity>> getQuotes() async {
    //get data from datasource that contain get data from json
    final models = await dataSource.getQuotes();
    //convert Quotemodel to QuoteEntity
    return models.map((model) {
      return QuoteEntity(
          id: model.id,
          text: model.text,
          author: model.author,
          category: model.category);
    }).toList();
  }

  @override
  Future<QuoteEntity> getDailyQuote()async {
 final randomQuote=  await dataSource.getDailyQuote();
 return QuoteEntity(
     id: randomQuote.id,
     text: randomQuote.text,
     author: randomQuote.author,
     category: randomQuote.category);
  }

}