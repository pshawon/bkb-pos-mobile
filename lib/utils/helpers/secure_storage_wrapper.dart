import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:bank_pos/utils/logging/logger.dart';
import 'encryption_helper.dart';

class SecureStorage {
  static final _storage = const FlutterSecureStorage();

  static Future<void> write(String key, String value) async {
    final encrypted = await EncryptionHelper.encryptText(value);
    await _storage.write(key: key, value: encrypted);
  }

  static Future<String?> read(String key) async {
    final rawValue = await _storage.read(key: key);
    if (rawValue == null) return null;

    try {
      return await EncryptionHelper.decryptText(rawValue);
    } catch (e) {
      POSLoggerHelper.error('Decryption failed, returning raw: $e\n $rawValue');
      return rawValue;
    }
  }

  static Future<void> deleteAll() async => _storage.deleteAll();
}
