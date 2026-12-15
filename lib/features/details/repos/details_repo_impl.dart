import 'package:bookly_app/core/errors/fauiler.dart';
import 'package:bookly_app/core/utils/api_services.dart';
import 'package:bookly_app/features/details/repos/details_repo.dart';
import 'package:bookly_app/features/home/data/model/book_model.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

class DetailsRepoImpl implements DetailsRepo {
  ApiServices apiServices;
  DetailsRepoImpl(this.apiServices);

  @override
  Future<Either<Failure, List<BookModel>>> fetchRelatedBooks({
    required String category,
  }) async {
    try {
      var result = await apiServices.fetchRelatedBooks(endPoint: 'volumes');
      var books = (result['items'] as List).map((e) {
        return BookModel.fromJson(e);
      }).toList();
      return right(books);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioException(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
}
