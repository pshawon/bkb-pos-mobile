import 'dart:convert';
import 'dart:math';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureKeyManager {
  static const _keyName = '{)_df,gj@#```""}pakhiPakk20.2*/5qyu7aPepyeKhay9.89';
  static final _secureStorage = const FlutterSecureStorage();

  /// Returns 32-byte AES key (Base64 encoded)
  static Future<String> getOrCreateKey() async {
    String? storedKey = await _secureStorage.read(key: _keyName);
    if (storedKey != null) return storedKey;

    final newKey = _generateRandomKey();
    await _secureStorage.write(key: _keyName, value: newKey);
    return newKey;
  }

  static String _generateRandomKey({int length = 32}) {
    final rand = Random.secure();
    final values = List<int>.generate(length, (_) => rand.nextInt(256));
    return base64Encode(values);
  }
}
