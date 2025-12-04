import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  ApiException({
    required this.message,
    this.statusCode,
    this.data,
  });

  @override
  String toString() => message;

  factory ApiException.fromDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException(
          message: 'Connection timeout. Please try again.',
          statusCode: 0,
        );

      case DioExceptionType.badResponse:
        return _handleBadResponse(dioException);

      case DioExceptionType.cancel:
        return ApiException(
          message: 'Request was cancelled',
          statusCode: 0,
        );

      case DioExceptionType.connectionError:
        return ApiException(
          message: 'No internet connection',
          statusCode: 0,
        );

      case DioExceptionType.badCertificate:
        return ApiException(
          message: 'Bad certificate',
          statusCode: 0,
        );

      case DioExceptionType.unknown:
        if (dioException.error != null &&
            dioException.error is ApiException) {
          return dioException.error as ApiException;
        }
        return ApiException(
          message: 'Unexpected error occurred',
          statusCode: 0,
        );
    }
  }

  static ApiException _handleBadResponse(DioException dioException) {
    final statusCode = dioException.response?.statusCode ?? 0;
    final data = dioException.response?.data;

    String message;
    switch (statusCode) {
      case 400:
        message = _extractMessage(data) ?? 'Bad request';
        break;
      case 401:
        message = 'Unauthorized. Please login again.';
        break;
      case 403:
        message = 'Forbidden. You don\'t have permission.';
        break;
      case 404:
        message = 'Resource not found';
        break;
      case 422:
        message = _extractMessage(data) ?? 'Validation error';
        break;
      case 500:
        message = 'Internal server error';
        break;
      case 502:
        message = 'Bad gateway';
        break;
      case 503:
        message = 'Service unavailable';
        break;
      default:
        message = 'Something went wrong';
    }

    return ApiException(
      message: message,
      statusCode: statusCode,
      data: data,
    );
  }

  static String? _extractMessage(dynamic data) {
    if (data == null) return null;

    if (data is Map<String, dynamic>) {
      // Try common message keys
      if (data.containsKey('message')) {
        return data['message'].toString();
      }
      if (data.containsKey('error')) {
        if (data['error'] is String) {
          return data['error'];
        }
        if (data['error'] is Map && data['error']['message'] != null) {
          return data['error']['message'].toString();
        }
      }
      if (data.containsKey('errors')) {
        if (data['errors'] is Map) {
          final errors = data['errors'] as Map;
          if (errors.isNotEmpty) {
            final firstError = errors.values.first;
            if (firstError is List && firstError.isNotEmpty) {
              return firstError.first.toString();
            }
            return firstError.toString();
          }
        }
      }
    }

    return null;
  }
}
