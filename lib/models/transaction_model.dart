class Transaction {
  final int id;
  final String posId;
  final String branchCode;
  final String txnId;
  final String accountNo;
  final String accountName;
  final String fatherName;
  final String motherName;
  final String village;
  final String union;
  final String mobileNo;
  final double amount;
  final DateTime receivedDate;
  final String location;
  final String userId;

  Transaction({
    required this.id,
    required this.posId,
    required this.branchCode,
    required this.txnId,
    required this.accountNo,
    required this.accountName,
    required this.fatherName,
    required this.motherName,
    required this.village,
    required this.union,
    required this.mobileNo,
    required this.amount,
    required this.receivedDate,
    required this.location,
    required this.userId,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['Id'],
      posId: json['PosId'],
      branchCode: json['BranchCode'],
      txnId: json['TxnId'],
      accountNo: json['AccountNo'],
      accountName: json['AccountName'],
      fatherName: json['FatherName'],
      motherName: json['MotherName'],
      village: json['Village'],
      union: json['Union'],
      mobileNo: json['MobileNo'],
      amount: double.parse(json['Amount'].toString()),
      receivedDate: DateTime.parse(json['ReceivedDate']),
      location: json['Location'],
      userId: json['UserId'],
    );
  }
}