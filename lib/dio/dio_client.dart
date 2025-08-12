
import 'package:dio/dio.dart';
import 'auth_interceptor/auth_interceptor.dart';

class DioClient {
  static final Dio _dio = Dio(BaseOptions(
    baseUrl: 'http://202.168.250.137:2525',
    validateStatus: (status) => status != null && status < 500,
  ));

  static Dio get dio => _dio;

  static void initialize() {
    _dio.interceptors.add(AuthInterceptor(_dio));

    _dio.interceptors.add(LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
    ));
  }
}
