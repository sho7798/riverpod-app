import 'package:dio/dio.dart';

/// Converts a low-level error into a message that is safe to show to users.
String friendlyErrorMessage(Object error) {
  if (error is! DioException) {
    return error.toString();
  }

  switch (error.type) {
    case DioExceptionType.connectionError:
      return 'No internet connection. Please check your network and try again.';
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return 'The connection timed out. Please try again.';
    case DioExceptionType.badResponse:
      final statusCode = error.response?.statusCode;
      if (statusCode == 401 || statusCode == 403) {
        return 'The API rejected the request. Please check the API key.';
      }
      return statusCode == null
          ? 'The server returned an error. Please try again.'
          : 'The server returned an error ($statusCode). Please try again.';
    default:
      return 'Something went wrong while loading the data. Please try again.';
  }
}
