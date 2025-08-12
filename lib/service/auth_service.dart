import 'package:bank_pos/dio/auth_interceptor/auth_interceptor.dart';
import 'package:bank_pos/models/user_model.dart';
import 'package:bank_pos/network/api_endpoints.dart';
import 'package:bank_pos/service/secure_storage_service.dart';
import 'package:bank_pos/utils/helpers/offlien_storage_helper.dart';
import 'package:bank_pos/utils/logging/logger.dart';
import 'package:bank_pos/models/daily_transaction_model.dart';
import 'package:bank_pos/models/transaction_response_model.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:bank_pos/utils/helpers/secure_storage_wrapper.dart';
import 'package:bank_pos/exceptions/network_exceptions.dart';
import 'package:bank_pos/utils/constants/storage_keys.dart';

class AuthService {
  final Dio dio;

  AuthService({Dio? dioClient})
      : dio = dioClient ?? Dio(BaseOptions(baseUrl: ApiEndpoints.baseUrl)) {
    dio.interceptors.add(AuthInterceptor(dio));
  }

  Future<UserModel?> login(String userId, String password) async {
    try {
      final response = await dio.post( ApiEndpoints.login, data: {
        'userId': userId,
        'password': password,
      });

      if (response.statusCode == 200) {
        final data = response.data;
        final token = data['Token'];
        final refreshToken = data['RefreshToken'];

        await SecureStorage.write(StorageKeys.tokenKey, token);
        await SecureStorage.write(StorageKeys.refreshTokenKey, refreshToken);

        POSLoggerHelper.info('Login successful.');
        final user = UserModel.fromJson(data);
        await SecureStorageService.saveUser(user);
        return user;
      } else {
        POSLoggerHelper.warning('Login failed: ${response.statusCode}');
        return null;
      }
    } on DioException catch (e) {
      final ex = NetworkException.fromDioException(e);
      POSLoggerHelper.error('Login Dio error: $ex');
      return null;
    } catch (e, stack) {
      POSLoggerHelper.error('Login error: $e\n$stack');
      return null;
    }
  }


  Future<bool> logout() async {
    try {
      final token = await SecureStorage.read(StorageKeys.tokenKey);
      final refreshToken = await SecureStorage.read(StorageKeys.refreshTokenKey);

      if (refreshToken == null) {
        POSLoggerHelper.warning('No refresh token found during logout');
        return false;
      }

      final response = await dio.post(
        ApiEndpoints.logout,
        data: {'RefreshToken': refreshToken},
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200 || response.statusCode == 401) {
        await SecureStorage.deleteAll();
        await SecureStorageService.deleteUser();
        POSLoggerHelper.debug('Logout successful.');
        return true;
      } else {
        POSLoggerHelper.warning('Logout failed: ${response.statusCode}');
        return false;
      }
    } on DioException catch (e) {
      final ex = NetworkException.fromDioException(e);
      POSLoggerHelper.error('Logout error: $ex');
      return false;
    } catch (e, stack) {
      POSLoggerHelper.error("Logout exception: $e\n$stack");
      return false;
    }
  }


  Future<bool?> postCollectionInfoWithRetry({
    required Map<String, dynamic> requestData,
    required BuildContext context,
    int maxRetries = 3,
  }) async {
    final connectivity = await Connectivity().checkConnectivity();

    if (connectivity == ConnectivityResult.none) {
      await OfflineStorageHelper.saveOfflineRequest(requestData);
      POSLoggerHelper.warning("No internet, data stored locally.");
      return null;
    }

    final validationError = _validateRequestData(requestData);
    if (validationError != null) {
      _showError(context, validationError);
      return false;
    }

    try {
      final response = await dio.post(
        ApiEndpoints.postCollectionInfo,
        data: [requestData],
      );

      switch (response.statusCode) {
        case 200:
          POSLoggerHelper.info('PostCollectionInfo success.');
          return true;
        case 422:
          _handleValidationError(response.data, context);
          return false;
        default:
          _handleUnexpectedError(response.statusCode, context);
          return false;
      }
    } on DioException catch (e) {
      final ex = NetworkException.fromDioException(e);
      _showError(context, ex.message);
      return false;
    } catch (e, stack) {
      POSLoggerHelper.error('Unexpected error: $e\n$stack');
      _showError(context, 'An unexpected error occurred.');
      return false;
    }
  }

  Future<TransactionResponseModel> getCollectionInfoByUser({
    required String posId,
    required BuildContext context,
    int pageNumber = 1,
    int pageSize = 10,
  }) async {
    try {
      final response = await dio.get(
        ApiEndpoints.collectionInfoByUser,
        queryParameters: {
          'pageNumber': pageNumber,
          'pageSize': pageSize,
          'posId': posId,
        },
      );

      if (response.statusCode == 200) {
        return TransactionResponseModel.fromJson(response.data);
      } else {
        final errorMessage = _parseApiError(response.data);
        _showError(context, errorMessage);
        throw Exception(errorMessage);
      }
    } on DioException catch (e) {
      final ex= NetworkException.fromDioException(e);
      _showError(context, ex.message);
      throw ex;
    } catch (e) {
      _showError(context, 'An unexpected error occurred');
      throw Exception('Unexpected error occurred');
    }
  }

  Future<DailyTransactionSummaryModel?> getDailyTransactionSummary() async {
    try {
      final response = await dio.get(ApiEndpoints.dailyTransactionSummary);
      if (response.statusCode == 200) {
        return DailyTransactionSummaryModel.fromJson(response.data);
      } else {
        POSLoggerHelper.warning('Unexpected status code: ${response.statusCode}');
        return null;
      }
    } on DioException catch (e){
      final ex = NetworkException.fromDioException(e);
      POSLoggerHelper.error('Network error in getDailyTransactionSummary: $ex');
      return null;

    } catch (e, stack) {
      POSLoggerHelper.error('Error in getDailyTransactionSummary: $e\n$stack');
      return null;
    }
  }

  // Helpers

  String? _validateRequestData(Map<String, dynamic> data) {
    if (double.tryParse(data['Amount'] ?? '') == null) {
      return 'Invalid amount format';
    }
    if (!RegExp(r'^[0-9]{11}$').hasMatch(data['MobileNo'] ?? '')) {
      return 'Mobile number must be 11 digits';
    }
    return null;
  }

  void _handleValidationError(dynamic errorData, BuildContext context) {
    String message = 'Validation failed';
    if (errorData is Map && errorData['errors'] is Map) {
      message = (errorData['errors'] as Map).entries
          .map((e) => '${e.key}: ${e.value.join(', ')}')
          .join('\n');
    }
    _showError(context, message);
  }

  void _handleUnexpectedError(int? statusCode, BuildContext context) {
    _showError(context, 'Unexpected server error (${statusCode ?? 'unknown'})');
  }

  void _showError(BuildContext context, String message) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 5),
        backgroundColor: Colors.red,
      ),
    );
  }

  String _parseApiError(dynamic errorData) {
    if (errorData is List && errorData.isNotEmpty) {
      final firstItem = errorData[0];
      if (firstItem is Map && firstItem['Message'] != null) {
        return firstItem['Message'];
      }
    } else if (errorData is Map) {
      return errorData['Message'] ??
          errorData['message'] ??
          errorData['error'] ??
          'Unknown server error';
    }
    return 'Failed to load data';
  }

  // Expose token fetchers if needed elsewhere
  Future<String?> getToken() async => await SecureStorage.read(StorageKeys.tokenKey);
  Future<String?> getRefreshToken() async => await SecureStorage.read(StorageKeys.refreshTokenKey);
}
