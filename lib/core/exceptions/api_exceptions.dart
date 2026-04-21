import "package:dio/dio.dart";

class ApiExceptions implements Exception {
  final String errorMessage;

  ApiExceptions({required this.errorMessage});

  static ApiExceptions fromDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout) {
      throw ApiExceptions(errorMessage: "Connection Timeout");
    } else if (e.type == DioExceptionType.connectionError) {
      throw ApiExceptions(errorMessage: "No Internet Connection");
    } else if (e.response?.statusCode == 400) {
      throw ApiExceptions(errorMessage: "Bad Request");
    } else if (e.response?.statusCode == 404) {
      throw ApiExceptions(errorMessage: "Resource Not Found");
    } else {
      throw ApiExceptions(errorMessage: "Something went wrong");
    }
  }

  @override
  String toString() {
    return errorMessage;
  }
}
