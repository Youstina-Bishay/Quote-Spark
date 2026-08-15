import 'package:quotespark_app/domain/repositories/quote_repository.dart';
import 'package:quotespark_app/presentation/cubit/quote_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuoteCubit extends Cubit<QuoteState>{
final QuoteRepository repository;

QuoteCubit(this.repository):super(const QuoteState());

Future<void> getQuotes() async{
  //start to recieve data so status now is loading
  emit(state.copyWith(status: Status.loading));

  try{
    final quotes = await repository.getQuotes();
    emit(state.copyWith(status:Status.success,
    data: quotes
    ));
  }catch(e){
    emit(state.copyWith(status: Status.error,
    errorMessage: e.toString()
    ));
  }
}
Future<void> getDailyQuote() async{
  //start to recieve data so status now is loading
  emit(state.copyWith(status: Status.loading));

  try{
    final dailyQuote = await repository.getDailyQuote();
    print("NEWWWWWW : ${dailyQuote.text}");
    emit(state.copyWith(status:Status.success,
    dailyQuote: dailyQuote
    ));
  }catch(e){
    emit(state.copyWith(status: Status.error,
    errorMessage: e.toString()
    ));
  }
}

}