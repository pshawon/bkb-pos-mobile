import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class OfflineStorageHelper {
  static const String key = '&*Lal89Fh+_%^Fiosnd';

  static Future<void> saveOfflineRequest(Map<String, dynamic> request) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getStringList(key) ?? [];
    existing.add(jsonEncode(request));
    await prefs.setStringList(key, existing);
  }

  static Future<List<Map<String, dynamic>>> getOfflineRequests() async {
    final prefs = await SharedPreferences.getInstance();
    final rawList = prefs.getStringList(key) ?? [];
    return rawList.map((e) => Map<String, dynamic>.from(jsonDecode(e))).toList();
  }

  static Future<void> clearOfflineRequests() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }
}
