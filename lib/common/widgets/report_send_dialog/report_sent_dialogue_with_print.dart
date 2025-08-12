import 'package:bank_pos/common/widgets/loading_overlay/loading_overlay_widget.dart';
import 'package:bank_pos/common/widgets/report_send_dialog/exclamation_animation.dart';
import 'package:bank_pos/common/widgets/report_send_dialog/tick_animation_success.dart';
import 'package:flutter/material.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import 'package:bank_pos/features/pos_printing/transaction_print.dart';
import 'package:bank_pos/utils/constants/sizes.dart';

class ReportSentScreenWithPrint extends StatefulWidget {
  final String title;
  final String message;
  final bool animationType;
  final bool showAnimation;
  final Map<String, dynamic> submittedData;
  final VoidCallback? onClose;

  const ReportSentScreenWithPrint({
    super.key,
    required this.title,
    required this.message,
    required this.animationType,
    required this.showAnimation,
    required this.submittedData,
    this.onClose,
  });

  @override
  State<ReportSentScreenWithPrint> createState() => _ReportSentScreenWithPrintState();
}

class _ReportSentScreenWithPrintState extends State<ReportSentScreenWithPrint> {
  bool _isPrinting = false;

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
        isLoading: _isPrinting,
        child:
     Scaffold(
      backgroundColor: POSColors.white,
      body: Column(
        children: [
          // Green Header with Tick Icon
          Container(
            width: double.infinity,
            color: POSColors.primary,
            padding: const EdgeInsets.symmetric(vertical: 50),
            child: Column(
              children: [
                // const TickAnimationSuccess(),
                widget.animationType ? TickAnimationSuccess(color: POSColors.white) : const ExclamationAnimation(),

                const SizedBox(height: POSSizes.spaceBtwItems),

                Text(
                  widget.title,
                  style: TextStyle(
                    fontSize: POSSizes.fontSizeXLg,
                    fontWeight: FontWeight.bold,
                    color: POSColors.white,
                  ),
                ),
                const SizedBox(height: POSSizes.sm),
                Text(
                  widget.message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: POSSizes.fontSizeLg,color: POSColors.white),
                ),
              ],
            ),
          ),

          // Card for submitted data
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    )
                  ],
                  borderRadius: BorderRadius.circular(POSSizes.borderRadiusLg),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                padding: const EdgeInsets.all(POSSizes.spaceBtwItems),
                child: Column(
                  children: [
                    _infoRow("Transaction ID", widget.submittedData['TxnId']),
                    const Divider(),
                    _infoRow("From", "${widget.submittedData['MobileNo']}"),
                    _infoRow("To", "${widget.submittedData['AccountNo']}"),
                    _infoRow("Amount", "৳ ${widget.submittedData['Amount']}"),
                    _infoRow("Name", widget.submittedData['AccountName']),
                    _infoRow("Father Name", widget.submittedData['FatherName']),
                    _infoRow("Mother Name", widget.submittedData['MotherName']),
                    _infoRow("Mobile", widget.submittedData['MobileNo']),
                  ],
                ),
              ),
            ),
          ),

          // Bottom Buttons
          SafeArea(
            minimum: const EdgeInsets.fromLTRB(20, 0, 20, 40),
            child: Row(
              children: [
                // Close Button
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.black,
                      backgroundColor: Colors.grey.shade300,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(POSSizes.borderRadiusMd),
                      ),
                    ),
                    onPressed: () {
                      widget.onClose?.call();
                      Navigator.of(context).pop();
                    },
                    child: const Text('Close', style: TextStyle(fontSize: POSSizes.fontSizeMd, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // Print Button
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: POSColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(POSSizes.borderRadiusMd),
                      ),
                    ),
                    onPressed: _isPrinting ? null : () => _showPrintConfirmation(context),
                    child: const Text('Print', style: TextStyle(fontSize: POSSizes.fontSizeMd, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    );
  }

  Widget _infoRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Text("$label:", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: POSSizes.fontSizeSm),
            ),
          ),
          Expanded(
            flex: 6,
            child: Text(value ?? '-', style: const TextStyle(fontSize: POSSizes.fontSizeSm),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showPrintConfirmation(BuildContext context) async {
    final shouldPrint = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Print Confirmation'),
        content: const Text('Are you sure you want to print?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('No')),
          TextButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Yes')),
        ],
      ),
    );

    if (shouldPrint == true) {
      setState(() => _isPrinting = true);
      try {
        await ThermalPrinterHelper.printThermal(
          context: context,
          transactionId: widget.submittedData['TxnId'] ?? '',
          posId : widget.submittedData['PosId'] ?? '',
          transactionTime: TimeOfDay.now().format(context),
          transactionDate: DateTime.now().toString().split(' ')[0],
          accountName: widget.submittedData['AccountName'] ?? '',
          accountNumber: widget.submittedData['AccountNo'] ?? '',
          mobileNumber: widget.submittedData['MobileNo'] ?? '',
          amount: widget.submittedData['Amount'].toString(),
          fatherName: widget.submittedData['FatherName'] ?? '',
          motherName: widget.submittedData['MotherName'] ?? '',
          village: widget.submittedData['Village'] ?? '',
          union: widget.submittedData['Union'] ?? '',
        );
      } finally {
        if (mounted) {
          setState(() => _isPrinting = false);
        }
      }
    }
  }
}
