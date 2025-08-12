import 'package:flutter/material.dart';
import 'package:bank_pos/common/widgets/appbar/top_appbar_common.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import 'package:bank_pos/features/pos/widgets/short_transaction_card.dart';
import 'package:bank_pos/models/transaction_model.dart';
import 'package:bank_pos/service/auth_service.dart';
import 'package:bank_pos/utils/logging/logger.dart';

class AppRecordScreen extends StatefulWidget {
  final String posId;

  const AppRecordScreen({super.key, required this.posId});

  @override
  State<AppRecordScreen> createState() => _AppRecordScreenState();
}

class _AppRecordScreenState extends State<AppRecordScreen> {
  final TransactionCardController controller = TransactionCardController();
  final ScrollController _scrollController = ScrollController();
  final AuthService _authService = AuthService();

  List<Transaction> _transactions = [];
  bool _isLoading = false;
  bool _hasMore = true;
  int _currentPage = 1;
  final int _pageSize = 10;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchTransactions();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200 &&
          !_isLoading &&
          _hasMore) {
        _fetchTransactions();
      }
    });
  }

  Future<void> _fetchTransactions({bool isRefresh = false}) async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await _authService.getCollectionInfoByUser(
        posId: widget.posId,
        context: context,
        pageNumber: isRefresh ? 1 : _currentPage,
        pageSize: _pageSize,
      );

      setState(() {
        if (isRefresh) {
          _transactions = result.data;
          _currentPage = 2;
        } else {
          _transactions.addAll(result.data);
          _currentPage++;
        }

        _hasMore = result.data.length == _pageSize;
      });
    } catch (e) {
      POSLoggerHelper.error('Error loading transactions: $e');
      if (mounted) {
        setState(() {
          _errorMessage = e.toString().replaceAll('Exception: ', '');
        });
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _onRefresh() async {
    await _fetchTransactions(isRefresh: true);
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
  }

  String _formatTime(DateTime date) {
    final hour = date.hour % 12;
    return '${hour == 0 ? 12 : hour}:${date.minute.toString().padLeft(2, '0')} ${date.hour < 12 ? 'AM' : 'PM'}';
  }

  String _formatAmount(double amount) {
    return amount.toStringAsFixed(2).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.backgroundGray,
      appBar: const TopAppBar(title: 'App Record'),
      body: SafeArea(
        bottom: true,
        child: _errorMessage != null
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(_errorMessage!, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => _fetchTransactions(isRefresh: true),
                child: const Text('Retry'),
              ),
            ],
          ),
        )
            : RefreshIndicator(
          onRefresh: _onRefresh,
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.all(6),
            itemCount: _transactions.length + (_hasMore ? 1 : 0),
            itemBuilder: (context, index) {
              if (index < _transactions.length) {
                final transaction = _transactions[index];
                return TransactionCard(
                  controller: controller,
                  transactionId: transaction.txnId,
                  posId : transaction.posId,
                  userName: transaction.userId,
                  transactionTime: _formatTime(transaction.receivedDate),
                  branchName: transaction.branchCode,
                  branchCode: transaction.branchCode,
                  accountName: transaction.accountName,
                  accountNumber: transaction.accountNo,
                  mobileNumber: transaction.mobileNo,
                  transactionDate: _formatDate(transaction.receivedDate),
                  fatherName: transaction.fatherName,
                  motherName: transaction.motherName,
                  village: transaction.village,
                  union: transaction.union,
                  amount: _formatAmount(transaction.amount),
                );
              } else {
                // Show loading indicator at the end
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.0),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
            },
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}