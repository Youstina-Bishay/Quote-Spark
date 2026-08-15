import 'package:equatable/equatable.dart';
import 'package:quotespark_app/domain/entities/quote_entity.dart';

enum Status { initial, loading, success, error }

class QuoteState extends Equatable {
  final Status status;
  final List<QuoteEntity>? data;
  final QuoteEntity? dailyQuote;
  final String? errorMessage;

  const QuoteState({
    this.status = Status.initial,
    this.data,
    this.dailyQuote,
    this.errorMessage
  });
  QuoteState copyWith({
    Status? status,
    List<QuoteEntity>? data,
    QuoteEntity? dailyQuote,
    String? errorMessage,
  }) {
    return QuoteState(
      status: status ?? this.status,
      data: data ?? this.data,
      dailyQuote: dailyQuote ?? this.dailyQuote,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
  @override
  List<Object?> get props => [
    status,
    data,
    dailyQuote,
    errorMessage,
  ];
}