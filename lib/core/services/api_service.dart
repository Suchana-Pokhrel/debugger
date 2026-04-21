import 'package:debugger/core/exceptions/api_exceptions.dart';
import 'package:debugger/core/exceptions/database_exception.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

const String _baseUrl = 'https://api.stackexchange.com/2.3/';

class ApiService {
  final Dio dio;

  ApiService()
      : dio = Dio(BaseOptions(
          baseUrl: _baseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        )) {
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        options.queryParameters
            .addAll({'key': dotenv.env["API_KEY"] ?? 'default_value'});
        handler.next(options);
      },
    ));
  }

  Future<List<dynamic>> searchAnswers(String query) async {
    try {
      final response = await dio.get('search/advanced', queryParameters: {
        'q': query,
        'order': 'desc',
        'site': 'stackoverflow',
        'sort': 'votes',
        'filter': 'withbody',
      });
      final items = response.data['items'] as List<dynamic>;
      return items;
    } on DioException catch (e) {
      throw ApiExceptions.fromDioError(e);
    } catch (e) {
      throw ErrorHandling(errorMessage: 'Error searching: $e');
    }
  }

  Future<List<dynamic>> fetchAnswer(int id) async {
    try {
      final response = await dio.get('questions/$id/answers', queryParameters: {
        'site': 'stackoverflow',
        'order': 'desc',
        'sort': 'votes',
        'filter': 'withbody',
      });
      final items = response.data['items'] as List<dynamic>;
      return items;
    } on DioException catch (e) {
      throw ApiExceptions.fromDioError(e);
    } catch (e) {
      throw ErrorHandling(errorMessage: 'Error fetching: $e');
    }
  }
}
