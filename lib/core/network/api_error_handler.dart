import 'package:dio/dio.dart';

class ErrorHandler implements Exception {
  late final String apiErrorModel;

  ErrorHandler.handle(dynamic error) {
    if (error is DioException) {
      apiErrorModel = _handleError(error);
    } else {
      apiErrorModel = 'Unknown Error occurred';
    }
  }

  String _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout with API server';
      case DioExceptionType.sendTimeout:
        return 'Send timeout in connection with API server';
      case DioExceptionType.receiveTimeout:
        return 'Receive timeout in connection with API server';
      case DioExceptionType.badResponse:
        return _handleBadResponse(error.response);
      case DioExceptionType.cancel:
        return 'Request to API server was cancelled';
      case DioExceptionType.connectionError:
        return 'No Internet connection';
      case DioExceptionType.unknown:
        return 'Unexpected error occurred';
      default:
        return 'Oops something went wrong';
    }
  }

  String _handleBadResponse(Response<dynamic>? response) {
    if (response != null && response.data != null) {
      try {
        if (response.data is Map<String, dynamic> &&
            response.data['message'] != null) {
          return response.data['message'] as String;
        }
      } catch (_) {}
    }
    return 'Received invalid status code: ${response?.statusCode}';
  }
}
