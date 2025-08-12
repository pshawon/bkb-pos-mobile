import 'dart:async';
import 'package:bank_pos/network/api_endpoints.dart';
import 'package:bank_pos/service/auth_service.dart';
import 'package:bank_pos/utils/constants/storage_keys.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:bank_pos/utils/helpers/offlien_storage_helper.dart';
import 'package:bank_pos/utils/helpers/secure_storage_wrapper.dart';
import 'package:bank_pos/utils/logging/logger.dart';

class ConnectivityManager {
  static final ConnectivityManager _instance = ConnectivityManager._internal();
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<ConnectivityResult>? _subscription;
  final authService = AuthService();
  bool _initialized = false ;

  factory ConnectivityManager() => _instance;

  ConnectivityManager._internal();

  void initialize() {
    if (_initialized) return;
    _initialized = true;
    _subscription?.cancel();
    _subscription = _connectivity.onConnectivityChanged.listen((ConnectivityResult result) {
      POSLoggerHelper.info("Connectivity Changes: $result");
      if (result != ConnectivityResult.none) {
        _syncOfflineData();
      }
    });
  }

  void dispose() {
    _subscription?.cancel();
    _initialized = false;
  }

  Future<void> _syncOfflineData() async {
    POSLoggerHelper.info('💡 Sync started');

    final List<Map<String, dynamic>> data = await OfflineStorageHelper.getOfflineRequests();
    POSLoggerHelper.info('💡 Offline data count: ${data.length}');

    if (data.isEmpty) {
      POSLoggerHelper.info('No offline data to sync.');
      return;
    }

    POSLoggerHelper.info('Attempting to refresh token before syncing offline data...');
    final refreshed = await refreshTokenManually();
    if (!refreshed) {
      POSLoggerHelper.warning('Token refresh failed. Sync aborted.');
      return;
    }

    String? token = await authService.getToken();

    if (token == null) {
      POSLoggerHelper.warning('No valid token found after refresh. Sync aborted.');
      return;
    }

    POSLoggerHelper.info('Token refreshed successfully. Starting offline data sync...');

    try {
      final response = await authService.dio.post(
        ApiEndpoints.postCollectionInfo,
        data: data,
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
          validateStatus: (status) => status != null && status < 500,
        ),
      );

      POSLoggerHelper.info('Response body: ${response.data}');

      if (response.statusCode == 200) {
        POSLoggerHelper.info('Offline data sync successful.');
        await OfflineStorageHelper.clearOfflineRequests();
      } else {
        POSLoggerHelper.warning('Sync failed with status: ${response.statusCode}');
      }
    } catch (e, stack) {
      POSLoggerHelper.error('Sync exception: $e\n$stack');
    }
  }

  Future<void> manualSync() => _syncOfflineData();

  Future<bool> refreshTokenManually() async {

    final refreshToken = await SecureStorage.read(StorageKeys.refreshTokenKey);
    if (refreshToken == null) {
      POSLoggerHelper.warning("⚠️ No refresh token available.");
      return false;
    }

    try {
      final response = await authService.dio.post(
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
        POSLoggerHelper.info("✅ Token refreshed manually.");
        return true;
      } else {
        POSLoggerHelper.warning("⚠️ Invalid token refresh response: ${response.data}");
        return false;
      }
    } catch (e, stack) {
      POSLoggerHelper.error("❌ Exception during manual token refresh: $e\n$stack");
      return false;
    }
  }


}
