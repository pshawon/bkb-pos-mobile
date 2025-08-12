import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:bank_pos/models/user_model.dart';

class SecureStorageService {
  static const _storage = FlutterSecureStorage();
  static const _userKey = 'rajibVaiNoChicks^&2.0214';
  static const _reportSentKey = '+{]re./%HnpotGeleJabe()';
  static const _reportSentDateKey = 'isToday*3.14WasThePiLastDay';


  static Future<void> saveUser(UserModel user) async {
    final jsonStr = jsonEncode(user.toJson());
    await _storage.write(key: _userKey, value: jsonStr);
  }

  static Future<UserModel?> getUser() async {
    final jsonStr = await _storage.read(key: _userKey);
    if (jsonStr == null) return null;

    final Map<String, dynamic> userMap = jsonDecode(jsonStr);
    return UserModel.fromJson(userMap);
  }

  static Future<void> deleteUser() async {
    await _storage.delete(key: _userKey);
  }

  // Save Report Sent State
  static Future<void> setReportSent(bool value) async {
    await _storage.write(key: _reportSentKey, value: value.toString());
    final today = DateTime.now().toIso8601String().split('T').first;
    await _storage.write(key: _reportSentDateKey, value: today);
  }

  // Get Report Sent State
  static Future<bool> isReportSentToday() async {
    final sentValue = await _storage.read(key: _reportSentKey);
    final sentDate = await _storage.read(key: _reportSentDateKey);
    final today = DateTime.now().toIso8601String().split('T').first;

    return sentValue == 'true' && sentDate == today;
  }

  // Reset Report State (optional helper)
  static Future<void> resetReportSent() async {
    await _storage.delete(key: _reportSentKey);
    await _storage.delete(key: _reportSentDateKey);
  }
}
