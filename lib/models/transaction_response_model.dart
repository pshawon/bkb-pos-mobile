import 'package:bank_pos/models/transaction_model.dart';

class TransactionResponseModel {
  final int totalRecords;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final List<Transaction> data;

  TransactionResponseModel({
    required this.totalRecords,
    required this.pageNumber,
    required this.pageSize,
    required this.totalPages,
    required this.data,
  });

  factory TransactionResponseModel.fromJson(Map<String, dynamic> json) {
    return TransactionResponseModel(
      totalRecords: json['TotalRecords'] ?? 0,
      pageNumber: json['PageNumber'] ?? 1,
      pageSize: json['PageSize'] ?? 10,
      totalPages: json['TotalPages'] ?? 1,
      data: (json['Data'] as List<dynamic>)
          .map((item) => Transaction.fromJson(item))
          .toList(),
    );
  }
}
