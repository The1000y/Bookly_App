import 'package:bookly_app/core/constants/app_strings.dart';
import 'package:dio/dio.dart';

class ApiServices {
  final String _baseUrl = 'https://www.googleapis.com/books/v1/';
  final Dio _dio;
  ApiServices(this._dio);



  Future<Map<String, dynamic>> fetchNewestBooks({
    required String endPoint,
  }) async {
    Map<String, dynamic> queryParameters = {
      'q': 'Programming',
      'key': AppStrings.apiKey,
      'filter': 'free-ebooks',
      'orderBy': 'newest',
    };

    var responce = await _dio.get(
      '$_baseUrl$endPoint',
      queryParameters: queryParameters,
      options: Options(
        connectTimeout:Duration(minutes: 1) ,
      )

    );
    // return BookModel.fromJson(responce.data);
    return responce.data;
  }

  Future<Map<String, dynamic>> fetchFeatureBooks({
    required String endPoint,
  }) async {
    Map<String, dynamic> queryParameters = {
      'q': 'Programming',
      'key': AppStrings.apiKey,
    };

    var responce = await _dio.get(
      '$_baseUrl$endPoint',
      queryParameters: queryParameters,
      options: Options(
        connectTimeout:Duration(minutes: 1) ,
      )
    );
    // return BookModel.fromJson(responce.data);
    return responce.data;
  }
  Future<Map<String, dynamic>> fetchRelatedBooks({
    required String endPoint,
  }) async {
    Map<String, dynamic> queryParameters = {
      'q': 'Programming',
      'key': AppStrings.apiKey,
      'orderBy' : 'relevance'

    };

    var responce = await _dio.get(
      '$_baseUrl$endPoint',
      queryParameters: queryParameters,
      options: Options(
        connectTimeout:Duration(minutes: 1) ,
      )
    );
    // return BookModel.fromJson(responce.data);
    return responce.data;
  }
}
