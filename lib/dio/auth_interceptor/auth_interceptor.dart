import 'dart:async';
import 'package:bank_pos/network/api_endpoints.dart';
import 'package:bank_pos/utils/constants/storage_keys.dart';
import 'package:dio/dio.dart';
import 'package:bank_pos/utils/helpers/secure_storage_wrapper.dart';
import 'package:bank_pos/utils/logging/logger.dart';

class AuthInterceptor extends Interceptor {
  final Dio dio;

  // Completer used to queue multiple refresh token requests
  Completer<bool>? _refreshCompleter;

  AuthInterceptor(this.dio);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      final token = await SecureStorage.read(StorageKeys.tokenKey);
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    } catch (e) {
      POSLoggerHelper.error("Failed to add Authorization header: $e");
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final statusCode = err.response?.statusCode;

    if (statusCode == 401 && !_isRetry(err.requestOptions)) {
      POSLoggerHelper.warning("🔁 Token expired. Attempting refresh...");

      try {
        if (_refreshCompleter == null) {
          _refreshCompleter = Completer();
          final success = await _refreshTokenFunc();
          _refreshCompleter!.complete(success);
          _refreshCompleter = null;
        } else {
          // Await ongoing refresh
          final success = await _refreshCompleter!.future;
          if (!success) {
            // If refresh failed, forward original error
            return handler.next(err);
          }
        }

        final newToken = await SecureStorage.read(StorageKeys.tokenKey);
        if (newToken == null) {
          POSLoggerHelper.error("❌ No new token after refresh.");
          await SecureStorage.deleteAll();
          return handler.next(err);
        }

        // Retry original request with new token
        final opts = err.requestOptions;
        opts.headers['Authorization'] = 'Bearer $newToken';
        opts.extra['retry'] = true;

        final response = await dio.fetch(opts);
        return handler.resolve(response);
      } catch (e) {
        POSLoggerHelper.error("❌ Retry after token refresh failed: $e");
        await SecureStorage.deleteAll();
        return handler.next(err);
      }
    } else if(statusCode==422){
      final data = err.response?.data;
      if (data != null && data['errors'] is Map<String, dynamic>) {
        final errors = data['errors'] as Map<String, dynamic>;
        final validationMessages = errors.entries.map((entry){
          final field = entry.key;
          final messages = (entry.value as List<dynamic>).join(', ');
          return '$field: $messages';
        }).join('\n');

        POSLoggerHelper.warning("⚠️ Validation failed:\n$validationMessages");
      } else {
        POSLoggerHelper.warning("⚠️ 422 received but errors format is unexpected: ${err.response?.data}");
      }

    }

    handler.next(err);
  }

  bool _isRetry(RequestOptions options) {
    return options.extra['retry'] == true;
  }

  Future<bool> _refreshTokenFunc() async {
    final refreshToken = await SecureStorage.read(StorageKeys.refreshTokenKey);
    if (refreshToken == null) {
      POSLoggerHelper.warning("⚠️ No refresh token available.");
      return false;
    }

    try {
      final response = await dio.post(
        ApiEndpoints.refreshToken,
        data: {'RefreshToken': refreshToken},
        options: Options(validateStatus: (_) => true),
      );

      if (response.statusCode == 200 &&
          response.data != null &&
          response.data['Token'] != null &&
          response.data['RefreshToken'] != null) {
        await SecureStorage.write(StorageKeys.tokenKey, response.data['Token']);
        await SecureStorage.write(StorageKeys.refreshTokenKey, response.data['RefreshToken']);
        POSLoggerHelper.info("✅ Token refreshed via interceptor.");
        return true;
      } else {
        POSLoggerHelper.warning("⚠️ Invalid token refresh response: ${response.data}");
        return false;
      }
    } catch (e, stack) {
      POSLoggerHelper.error("❌ Exception during token refresh: $e\n$stack");
      return false;
    }
  }
}
