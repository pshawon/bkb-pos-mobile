import 'dart:convert';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'secure_key_manager.dart';

class EncryptionHelper {
  static Future<String> encryptText(String plainText) async {
    final base64Key = await SecureKeyManager.getOrCreateKey();
    final key = encrypt.Key.fromBase64(base64Key);
    final iv = encrypt.IV.fromSecureRandom(16);
    final encrypter = encrypt.Encrypter(encrypt.AES(key));

    final encrypted = encrypter.encrypt(plainText, iv: iv);
    final data = jsonEncode({'iv': iv.base64, 'cipher': encrypted.base64});

    return base64Encode(utf8.encode(data));
  }

  static Future<String> decryptText(String encoded) async {
    final base64Key = await SecureKeyManager.getOrCreateKey();
    final key = encrypt.Key.fromBase64(base64Key);
    final encrypter = encrypt.Encrypter(encrypt.AES(key));

    final decoded = utf8.decode(base64Decode(encoded));
    final Map<String, dynamic> data = jsonDecode(decoded);

    final iv = encrypt.IV.fromBase64(data['iv']);
    final cipher = data['cipher'];

    return encrypter.decrypt64(cipher, iv: iv);
  }
}
