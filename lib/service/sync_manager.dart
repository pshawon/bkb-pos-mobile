import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bank_pos/utils/helpers/offlien_storage_helper.dart';
import 'auth_service.dart';

class SyncManager {
  final AuthService authService;
  final BuildContext context;

  SyncManager({required this.authService, required this.context}) {
    _initConnectivityListener();
  }

  void _initConnectivityListener() {
    Connectivity().onConnectivityChanged.listen((result) async {
      if (result != ConnectivityResult.none) {
        print('Connectivity restored, syncing offline data...');
        await _syncOfflineData();
      }
    });
  }

  Future<void> _syncOfflineData() async {
    final offlineData = await OfflineStorageHelper.getOfflineRequests();
    if (offlineData.isEmpty) {
      print('No offline data to sync.');
      return;
    }

    print('Attempting to sync ${offlineData.length} offline request(s)...');

    for (final request in offlineData) {
      final success = await authService.postCollectionInfoWithRetry(
        requestData: request,
        context: context,
      );

      if (success == true) {
        print('Request synced successfully, removing from offline storage.');
        await _removeOfflineRequest(request);
      } else {
        print('Sync failed for a request, will retry later.');
        break;
      }
    }
  }

  Future<void> _removeOfflineRequest(Map<String, dynamic> request) async {
    final currentList = await OfflineStorageHelper.getOfflineRequests();
    currentList.removeWhere((element) => mapEquals(element, request));
    final prefs = await SharedPreferences.getInstance();
    final updatedList = currentList.map((e) => jsonEncode(e)).toList();
    await prefs.setStringList(OfflineStorageHelper.key, updatedList);
  }
}
