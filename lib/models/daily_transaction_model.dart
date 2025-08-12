class DailyTransactionSummaryModel {
  final double totalAmount;
  final int totalTransactions;

  DailyTransactionSummaryModel({
    required this.totalAmount,
    required this.totalTransactions,
  });

  factory DailyTransactionSummaryModel.fromJson(Map<String, dynamic> json) {
    return DailyTransactionSummaryModel(
      totalAmount: double.tryParse(json['TotalAmount'].toString()) ?? 0.0,
      totalTransactions: int.tryParse(json['TotalTransactionCount'].toString()) ?? 0,
    );
  }

}
