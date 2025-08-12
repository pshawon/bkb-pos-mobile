import 'dart:async';

import 'package:app_settings/app_settings.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:blue_thermal_printer/blue_thermal_printer.dart';
import 'package:image/image.dart' as img;
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/services.dart';
import 'dart:typed_data';
import 'package:bank_pos/service/secure_storage_service.dart';
import 'package:bank_pos/utils/helpers/pos_printing_text_helper.dart';

import '../../utils/logging/logger.dart';

class ThermalPrinterHelper {
  static final BlueThermalPrinter _bluetooth = BlueThermalPrinter.instance;
  static BluetoothDevice? _connectedPrinter;

  static Future<void> printThermal({
    required BuildContext context,
    required String transactionId,
    required String posId,
    required String transactionTime,
    required String transactionDate,
    required String accountName,
    required String accountNumber,
    required String mobileNumber,
    required String amount,
    required String fatherName,
    required String motherName,
    required String village,
    required String union,
  }) async {
    try {
      if (!await _requestPermissions(context)) return;

      bool isOn = await _bluetooth.isOn ?? false;
      if (!isOn) {
        bool? openSettings = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text("Enable Bluetooth"),
            content: const Text("BKB POS Print Service wants to turn on Bluetooth."),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Deny")),
              TextButton(onPressed: () => Navigator.pop(context, true), child: const Text("Allow")),
            ],
          ),
        );
        if (openSettings == true) {
          await AppSettings.openAppSettings(type: AppSettingsType.bluetooth);
          _showSnackbar(context, "Please enable Bluetooth manually from settings.");
          return;
        } else {
          _showSnackbar(context, "Bluetooth is required for printing.");
          return;
        }
      }

      List<BluetoothDevice> devices = (await _bluetooth.getBondedDevices()) ?? [];
      if (devices.isEmpty) {
        _showSnackbar(context, 'No paired Bluetooth printer is found');
        return;
      }

      BluetoothDevice? selectedDevice = _connectedPrinter;
      if (selectedDevice == null) {
        selectedDevice = await showDialog<BluetoothDevice>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Select a Printer'),
            content: SizedBox(
              height: 300,
              width: double.maxFinite,
              child: ListView.builder(
                itemCount: devices.length,
                itemBuilder: (context, index) {
                  final device = devices[index];
                  return ListTile(
                    title: Text(device.name ?? "Unknown"),
                    subtitle: Text(device.address ?? ""),
                    onTap: () => Navigator.pop(context, device),
                  );
                },
              ),
            ),
          ),
        );
        if (selectedDevice == null) return;
      }

      bool? isConnected = await _bluetooth.isConnected;

      if (isConnected != true) {
        if (selectedDevice.address == null) {
          _showSnackbar(context,'Invalid printer address. Please reselect the printer.');
          return;
        }

        POSLoggerHelper.info('Attempting to connect to printer: ${selectedDevice.name} - ${selectedDevice.address}');

        try {
          await _bluetooth.connect(selectedDevice).timeout(
            const Duration(seconds: 7),
            onTimeout: () {
              throw TimeoutException('Connection timed out');
            },
          );

          await Future.delayed(const Duration(seconds: 2));
          POSLoggerHelper.debug('Connected to printer successfully.');
        } catch (e) {
          POSLoggerHelper.error("Connection error: $e");
          _showSnackbar(context, 'Connection failed: Printer is not responding');
          return;
        }
      }


      _connectedPrinter = selectedDevice;
      bool? printBankCopy = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Print Bank Copy?"),
          content: const Text("Do you want to print the bank copy now?"),
          actions: [
            TextButton(child: const Text("No"), onPressed: () => Navigator.pop(context, false)),
            TextButton(child: const Text("Yes"), onPressed: () => Navigator.pop(context, true)),
          ],
        ),
      );

      await _printReceiptCopy(
        context: context,
        transactionId: transactionId,
        posId : posId,
        transactionTime: transactionTime,
        transactionDate: transactionDate,
        accountName: accountName,
        accountNumber: accountNumber,
        mobileNumber: mobileNumber,
        amount: amount,
        fatherName: fatherName,
        motherName: motherName,
        village: village,
        union: union,
        copyType: "USER COPY",
      );



      if (printBankCopy == true) {
        await _printReceiptCopy(
          context: context,
          transactionId: transactionId,
          posId : posId,
          transactionTime: transactionTime,
          transactionDate: transactionDate,
          accountName: accountName,
          accountNumber: accountNumber,
          mobileNumber: mobileNumber,
          amount: amount,
          fatherName: fatherName,
          motherName: motherName,
          village: village,
          union: union,
          copyType: "BANK COPY",
        );
      }

      await _bluetooth.disconnect();
    } catch (e) {
      debugPrint("Print error: $e");
      _showSnackbar(context, 'Error during print: $e');
    }
  }

  static Future<void> _printReceiptCopy({
    required BuildContext context,
    required String transactionId,
    required String posId,
    required String transactionTime,
    required String transactionDate,
    required String accountName,
    required String accountNumber,
    required String mobileNumber,
    required String amount,
    required String fatherName,
    required String motherName,
    required String village,
    required String union,
    required String copyType,
  }) async {
    try {
      final user = await SecureStorageService.getUser();
      _bluetooth.printCustom("ACF/114", 1, 1);
      _bluetooth.printNewLine();

      final ByteData byteData = await rootBundle.load('assets/logos/bkb-logo-two.png');
      final Uint8List rawBytes = byteData.buffer.asUint8List();
      final img.Image? original = img.decodeImage(rawBytes);
      if (original != null) {
        final img.Image whiteBg = img.Image(width: original.width, height: original.height, numChannels: 4)
          ..clear(img.ColorRgb8(255, 255, 255));
        img.compositeImage(whiteBg, original);
        final img.Image resized = img.copyResize(whiteBg, width: 150, height: 120, interpolation: img.Interpolation.average);
        final Uint8List resizedBytes = Uint8List.fromList(img.encodePng(resized));
        _bluetooth.printImageBytes(resizedBytes);
      }


      _bluetooth.printCustom("BANGLADESH KRISHI BANK", 1, 1);
      _bluetooth.printCustom("POSID: $posId", 0, 1);
      _bluetooth.printCustom("TXNID: $transactionId", 0, 1);
      _bluetooth.printCustom("DATE: $transactionDate  TIME: $transactionTime", 0, 1);
      _bluetooth.printNewLine();

      _bluetooth.printCustom("LOAN COLLECTION", 1, 1);
      _bluetooth.printCustom("ACC: $accountNumber", 0, 1);
      _bluetooth.printNewLine();

      _bluetooth.printCustom("AMOUNT  TK $amount", 1, 1);
      _bluetooth.printCustom("(AMOUNT RECEIVED)", 0, 1);
      _bluetooth.printNewLine();

      _bluetooth.printCustom(PosPrintingRelated.formatLeftRightEdge("ACC NAME", accountName), 0, 0);
      _bluetooth.printCustom(PosPrintingRelated.formatLeftRightEdge("FATHER", fatherName), 0, 0);
      _bluetooth.printCustom(PosPrintingRelated.formatLeftRightEdge("MOTHER", motherName), 0, 0);
      _bluetooth.printCustom(PosPrintingRelated.formatLeftRightEdge("MOBILE", mobileNumber), 0, 0);
      _bluetooth.printCustom(PosPrintingRelated.formatLeftRightEdge("VILLAGE", village), 0, 0);
      _bluetooth.printCustom(PosPrintingRelated.formatLeftRightEdge("UNION", union), 0, 0);
      _bluetooth.printCustom(PosPrintingRelated.formatLeftRightEdge("REGION", user?.region ?? "Unknown"), 0, 0);
      _bluetooth.printCustom(PosPrintingRelated.formatLeftRightEdge("DIVISION", user?.division ?? "Unknown"), 0, 0);
      _bluetooth.printNewLine();

      _bluetooth.printCustom("SIGNATURE: _________________", 0, 1);
      _bluetooth.printNewLine();

      _bluetooth.printCustom("POS USER: ${user?.userName ?? "Unknown"}, PfNo: ${user?.pfNo ?? "Unknown"}", 0, 1);
      _bluetooth.printCustom("(THANKS FOR STAYING WITH BKB)", 0, 1);
      _bluetooth.printCustom("*****$copyType*****", 0, 1);
      _bluetooth.printNewLine();
      _bluetooth.printCustom("-----------------------------", 0, 1);

    } catch (e) {
      _showSnackbar(context, 'Failed to print receipt: $e');
    }
  }

  static Future<bool> _requestPermissions(BuildContext context) async {
    final bluetoothStatus = await Permission.bluetooth.request();
    final connectStatus = await Permission.bluetoothConnect.request();
    final locationStatus = await Permission.location.request();

    if (bluetoothStatus.isGranted && connectStatus.isGranted && locationStatus.isGranted) {
      return true;
    }
    _showSnackbar(context, 'Bluetooth/location permission denied.');
    return false;
  }

  static void _showSnackbar(BuildContext context, String message) {
    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger != null) {
      messenger.showSnackBar(
        SnackBar(content: Text(message), backgroundColor: POSColors.error ),
      );
    }
  }
}
