import 'package:bank_pos/common/widgets/appbar/top_appbar_common.dart';
import 'package:flutter/material.dart';
import 'package:bank_pos/features/pos/widgets/short_sync_card.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import 'package:intl/intl.dart';


import '../../../../models/user_model.dart';
import '../../../../utils/helpers/offlien_storage_helper.dart';

class PendingSyncScreen extends StatefulWidget {
  final UserModel userModel;
   PendingSyncScreen({super.key,required this.userModel});

  @override
  State<PendingSyncScreen> createState() => _PendingSyncScreenState();
}

class _PendingSyncScreenState extends State<PendingSyncScreen> {
  List<Map<String, dynamic>> pendingData = [];

  @override
  void initState() {
    super.initState();
    _loadPendingData();
  }

  Future<void> _loadPendingData() async {
    final allData = await OfflineStorageHelper.getOfflineRequests();
    setState(() => pendingData = allData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.backgroundGray,
      appBar: const TopAppBar(title: 'Pending Sync'),
      body: ListView.builder(
        padding: const EdgeInsets.all(6),
        itemCount: pendingData.length,
        itemBuilder: (_, index) {
          final item = pendingData[index];
          return PendingTransactionCard(
            controller: PendingTransactionCardController(),
            transactionId: DateTime.now().millisecondsSinceEpoch.toString(),
            posId: item['posId'] ?? '',
            userName: item['UserId'] ?? '',
            transactionTime: DateFormat('hh:mm a').format(DateTime.now()),
            branchName: widget.userModel.branchName,
            branchCode: widget.userModel.branchCode,
            accountName: item['AccountName'] ?? '',
            accountNumber: item['AccountNo'] ?? '',
            mobileNumber: item['MobileNo'] ?? '',
            fatherName: item['FatherName'] ?? '',
            motherName: item['MotherName'] ?? '',
            village: item['Village'] ?? '',
            union: item['Union'] ?? '',
            transactionDate: DateFormat('dd.MM.yyyy').format(DateTime.now()),
            amount: item['Amount'] ?? '',
          );
        },
      ),
    );
  }
}
