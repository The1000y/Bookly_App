import 'package:bookly_app/core/errors/fauiler.dart';
import 'package:bookly_app/features/home/data/model/book_model.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class DetailsRepo {
    Future<Either<Failure, List<BookModel>>> fetchRelatedBooks({required String category});

}