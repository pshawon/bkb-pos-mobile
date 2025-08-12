import 'package:bank_pos/features/pos/screens/loan_collection/loan_collection_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:bank_pos/features/pos/screens/app_Record/app_record.dart';
import 'package:bank_pos/features/pos/screens/daily_report/daily_report.dart';
import 'package:bank_pos/features/pos/screens/pending_sync/pending_sync.dart';
import 'package:bank_pos/models/user_model.dart';

class AppRoutes {
  static void goToDailyReport(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const DailyReportScreen()),
    );
  }

  static void goToLoanCollection(BuildContext context, UserModel user) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => LoanCollectionScreen(userModel: user)),
    );
  }


  static void goToAppRecord(BuildContext context, String posId) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AppRecordScreen(posId: posId)),
    );
  }

  static void goToPendingSync(BuildContext context, UserModel user) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PendingSyncScreen(userModel: user)),
    );
  }
}
