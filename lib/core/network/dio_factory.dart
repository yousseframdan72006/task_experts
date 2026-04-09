import 'package:dio/dio.dart';

class DioFactory {
  /// private constructor as I don't want to allow creating an instance of this class
  DioFactory._();

  static Dio? dio;

  static Dio getDio({String baseUrl = 'https://dummyjson.com'}) {
    Duration timeOut = const Duration(seconds: 15);

    if (dio == null) {
      dio = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: timeOut,
          receiveTimeout: timeOut,
          sendTimeout: timeOut,
          headers: const {'Content-Type': 'application/json'},
        ),
      );
      // We can add interceptors here later if needed
      return dio!;
    } else {
      return dio!;
    }
  }
}

