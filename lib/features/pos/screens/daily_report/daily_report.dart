import 'package:bank_pos/models/user_model.dart';
import 'package:bank_pos/service/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:bank_pos/common/widgets/appbar/top_appbar_common.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import 'package:bank_pos/utils/constants/sizes.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:bank_pos/common/widgets/logout_bottom_sheet/logout_bottom_sheet.dart';
import 'package:bank_pos/common/widgets/report_send_dialog/report_sent_dialog.dart';
import 'package:intl/intl.dart';
import 'package:bank_pos/service/secure_storage_service.dart';
import 'package:bank_pos/utils/helpers/generate_pos_id.dart';
import 'package:bank_pos/models/daily_transaction_model.dart';

class DailyReportScreen extends StatefulWidget {
  const DailyReportScreen({super.key});

  @override
  State<DailyReportScreen> createState() => _DailyReportScreenState();
}

class _DailyReportScreenState extends State<DailyReportScreen> {
  bool isReportSent = false;
  bool isSending = false;
  DailyTransactionSummaryModel? _summary;
  bool _isLoadingSummary = true;


  UserModel? user;
  String posID = " ";

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final fetchedUser = await SecureStorageService.getUser();
    final fetchedPosID = await generatePosID();
    final reportSent = await SecureStorageService.isReportSentToday();

    setState(() {
      user = fetchedUser;
      posID = fetchedPosID;
      isReportSent = reportSent;
    });

    try {
      final summary = await AuthService().getDailyTransactionSummary();
      setState(() {
        _summary = summary;
        _isLoadingSummary = false;
      });
    } catch (e) {
      setState(() {
        _isLoadingSummary = false;
      });
      // Optionally show an error
      print('Failed to fetch summary: $e');
    }
  }


  @override
  Widget build(BuildContext context) {
    final String formattedDate = DateFormat('d MMMM yyyy').format(DateTime.now());

    return Scaffold(
      appBar: const TopAppBar(title: 'Daily Report'),
      backgroundColor: POSColors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _InfoTile(label: 'POS ID', value: posID),
            _InfoTile(label: 'Date', value: formattedDate),
            _InfoTile(label: 'Branch Name', value: user?.branchName ?? ''),
            _InfoTile(label: 'Branch Code', value: user?.branchCode ?? ''),

            const SizedBox(height: POSSizes.spaceBtwItems),
            const Divider(),

            Text(
              'Transaction Summary',
              style: TextStyle(
                fontSize: POSSizes.fontSizeLg,
                fontWeight: FontWeight.bold,
                color: POSColors.primary,
              ),
            ),
            const SizedBox(height: POSSizes.sm),

            _InfoTile(
              label: 'Total Transactions',
              value: _isLoadingSummary
                  ? 'Loading...'
                  : (_summary?.totalTransactions.toString() ?? 'N/A'),
            ),
            _InfoTile(
              label: 'Total Amount',
              value: _isLoadingSummary
                  ? 'Loading...'
                  : '৳ ${_summary?.totalAmount.toStringAsFixed(2) ?? 'N/A'}',
            ),


            const Spacer(),

            SafeArea(
              minimum: const EdgeInsets.only(bottom: 16),
              child: SizedBox(
                height: 57,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: (isReportSent || isSending)
                      ? null
                      : () {
                    LogoutBottomSheet.show(
                      context: context,
                      title: 'Are you sure you want to Send Data?',
                      confirmText: 'Send',
                      cancelText: 'Collect More',
                      confirmButtonStyle: TextButton.styleFrom(
                        backgroundColor: POSColors.primary,
                        foregroundColor: POSColors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      cancelButtonStyle: TextButton.styleFrom(
                        backgroundColor: POSColors.white,
                        foregroundColor: POSColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(color: POSColors.logoutButton, width: 2),
                      ),
                      confirmTextStyle: const TextStyle(
                        fontSize: POSSizes.fontSizeMd,
                        fontWeight: FontWeight.bold,
                        color: POSColors.white,
                      ),
                      cancelTextStyle: const TextStyle(
                        fontSize: POSSizes.fontSizeMd,
                        fontWeight: FontWeight.bold,
                        color: POSColors.black,
                      ),
                      onConfirm: () async {
                        if (isReportSent || isSending) return;

                        Navigator.pop(context);

                        setState(() {
                          isSending = true;
                        });

                        await SecureStorageService.setReportSent(true);

                        setState(() {
                          isSending = false;
                          isReportSent = true;
                        });

                        showDialog(
                          context: context,
                          builder: (context) => const ReportSentDialog(
                            title: 'Report Sent!',
                            message: 'The daily report has been successfully sent.',
                            tickColor: POSColors.primary,
                          ),
                        );
                      },
                      onCancel: () => Get.back(),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isReportSent
                        ? Colors.grey
                        : POSColors.primary,
                    foregroundColor: POSColors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: isSending
                      ? const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(POSColors.white),
                  )
                      : Text(
                    isReportSent ? "Sent" : "Send",
                    style: const TextStyle(
                      fontSize: POSSizes.fontSizeLg,
                      fontWeight: FontWeight.bold,
                      color: POSColors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String label;
  final String value;

  const _InfoTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: POSSizes.fontSizeMd,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: POSSizes.fontSizeMd,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
