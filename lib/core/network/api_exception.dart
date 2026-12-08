import 'package:dio/dio.dart';

class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode});
  final String message;
  final int? statusCode;

  factory ApiException.fromDio(DioException error) {
    final message = switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => 'Request timed out',
      DioExceptionType.cancel => 'Request cancelled',
      DioExceptionType.connectionError => 'Connection failed',
      _ => 'Request failed',
    };
    return ApiException(message, statusCode: error.response?.statusCode);
  }
}
