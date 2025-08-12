import 'package:device_info_plus/device_info_plus.dart';
import 'dart:io';

Future<String> generatePosID() async {
  String imeiLast4 = '0000'; // default fallback
  final now = DateTime.now();

  try {
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      final androidId = androidInfo.id;
      // Use only digits
      final digits = androidId.replaceAll(RegExp(r'\D'), '');
      if (digits.length >= 4) {
        imeiLast4 = digits.substring(digits.length - 4);
      }
    } else {
      // For iOS or other platforms use a random fallback
      imeiLast4 = '9999';
    }
  } catch (_) {
    // In case of error, use fallback
    imeiLast4 = '8888';
  }

  String twoDigit(int n) => n.toString().padLeft(2, '0');

  final day = twoDigit(now.day);
  final month = twoDigit(now.month);
  final year = twoDigit(now.year % 100); // last two digits
  final hour = twoDigit(now.hour);
  final minute = twoDigit(now.minute);
  final second = twoDigit(now.second);

  return '$imeiLast4$day$month$year$hour$minute$second';
}
