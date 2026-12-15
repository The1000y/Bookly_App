import 'package:bookly_app/features/details/repos/details_repo.dart';
import 'package:bookly_app/features/home/data/model/book_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'details_book_state.dart';

class DetailsBookCubit extends Cubit<DetailsBookState> {
  DetailsRepo detailsRepo;
  DetailsBookCubit(this.detailsRepo) : super(DetailsBookInitial());
  Future<void> fetchRelatedBooks(String category) async {
    emit(DetailsBookLoading());
    var result = await detailsRepo.fetchRelatedBooks(category: category);

    result.fold(
      (failure) {
        return emit(DetailsBookError(failure.errorMessage));
      },
      (success) {
        return emit(DetailsBookSuccess(success));
      },
    );
  }
}
