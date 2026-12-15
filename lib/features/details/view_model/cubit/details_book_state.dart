part of 'details_book_cubit.dart';

sealed class DetailsBookState extends Equatable {
  const DetailsBookState();

  @override
  List<Object> get props => [];
}

final class DetailsBookInitial extends DetailsBookState {}

final class DetailsBookLoading extends DetailsBookState {}

final class DetailsBookSuccess extends DetailsBookState {
  final List<BookModel> books;

  const DetailsBookSuccess(this.books);
}

final class DetailsBookError extends DetailsBookState {
  final String errorMessage;

  const DetailsBookError(this.errorMessage);
}
