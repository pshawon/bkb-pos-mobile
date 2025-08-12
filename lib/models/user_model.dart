class UserModel {
  final String branchCode;
  final String userName;
  final String pfNo;
  final String userId;
  final String branchName;
  final String region;
  final String division;

  UserModel({
    required this.branchCode,
    required this.userName,
    required this.pfNo,
    required this.userId,
    required this.branchName,
    required this.region,
    required this.division,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      branchCode: json['BranchCode'],
      userName: json['UserName'],
      pfNo: json['PfNo'],
      userId: json['UserId'],
      branchName: json['BranchName'],
      region: json['Region'],
      division: json['Division'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'BranchCode': branchCode,
      'UserName': userName,
      'PfNo': pfNo,
      'UserId': userId,
      'BranchName': branchName,
      'Region': region,
      'Division': division,
    };
  }


}
