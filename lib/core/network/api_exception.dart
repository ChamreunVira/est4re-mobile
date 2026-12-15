import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException({required this.message, this.statusCode});

  factory ApiException.fromDioError(DioException error) {
    switch(error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiException(message: "Connection timeout. Please try again.");
      case DioExceptionType.sendTimeout:
        // TODO: Handle this case.
        throw UnimplementedError();
      case DioExceptionType.receiveTimeout:
        // TODO: Handle this case.
        throw UnimplementedError();
      case DioExceptionType.badCertificate:
        // TODO: Handle this case.
        throw UnimplementedError();
      case DioExceptionType.badResponse:
        // TODO: Handle this case.
        throw UnimplementedError();
      case DioExceptionType.cancel:
        // TODO: Handle this case.
        throw UnimplementedError();
      case DioExceptionType.connectionError:
        // TODO: Handle this case.
        throw UnimplementedError();
      case DioExceptionType.unknown:
        // TODO: Handle this case.
        throw UnimplementedError();
      case DioExceptionType.transformTimeout:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
  }

  static String _getErrorMessage(int? statusCode) {
    switch(statusCode) {
      case 400:
        return 'Bad request.';
      case 401:
        return 'Unauthorized. please login again.';
      case 403:
        return 'You do not have permission.';
      case 404:
        return 'Resource not found.';
      case 422:
        return 'Validation failed';
      case 500:
        return 'Internal server error.';
      case 503:
        return 'Server is temporary';
      default:
        return 'An unexcepted server error occurred.';
    }
  }

  @override
  String toString() => message;

}
