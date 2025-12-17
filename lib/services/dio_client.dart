import 'package:dio/dio.dart';

class DioClient {
  static final Dio _dio = Dio();

  static Dio get instance {
    _dio.options
      ..baseUrl = 'https://fakestoreapi.com'
      ..connectTimeout = const Duration(seconds: 15)
      ..receiveTimeout = const Duration(seconds: 15);

    // In log khi debug (rất tiện)
    _dio.interceptors.add(LogInterceptor(
      responseBody: true,
      requestBody: true,
      request: true,
      responseHeader: false,
    ));

    return _dio;
  }
}