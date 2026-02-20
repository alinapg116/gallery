import 'package:dio/dio.dart';

class DioErrorHandler {
  static String handle(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.connectionError) {
      return "No internet connection";
    }

    final statusCode = e.response?.statusCode;

    switch (statusCode) {
      case 400:
        return "Bad request";
      case 401:
        return "Unauthorized";
      case 403:
        return "Access denied";
      case 404:
        return "Not found";
      case 500:
        return "Server error";
      default:
        return "Something went wrong";
    }
  }
}
