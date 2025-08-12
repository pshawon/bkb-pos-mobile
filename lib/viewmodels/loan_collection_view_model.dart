import 'package:flutter/material.dart';
import 'package:bank_pos/models/user_model.dart';
import 'package:bank_pos/service/auth_service.dart';
import 'package:bank_pos/utils/helpers/get_current_location.dart';

class LoanCollectionViewModel with ChangeNotifier {
  final UserModel userModel;
  final AuthService authService;

  LoanCollectionViewModel({
    required this.userModel,
    required this.authService,
  });

  // Form controllers
  final TextEditingController accountNoController = TextEditingController();
  final TextEditingController accountNameController = TextEditingController();
  final TextEditingController fatherController = TextEditingController();
  final TextEditingController motherController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController villageController = TextEditingController();
  final TextEditingController unionController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  // State variables
  bool _isSubmitting = false;
  bool get isSubmitting => _isSubmitting;

  bool _showLoading = false;
  bool get showLoading => _showLoading;

  void setShowLoading(bool value) {
    _showLoading = value;
    notifyListeners();
  }


  final Map<String, bool> _fieldTouched = {
    'accountNo': false,
    'accountName': false,
    'father': false,
    'mother': false,
    'mobile': false,
    'village': false,
    'union': false,
    'amount': false,
  };

  // Validation methods
  String? validateAccountNo(String? value) {
    if (value == null || value.isEmpty) return 'Please enter account number';
    if (!RegExp(r'^\d+$').hasMatch(value)) return 'Enter numbers only';
    if (value.length != 9) return 'Enter valid account number';
    return null;
  }

  String? validateAccountName(String? value) =>
      value == null || value.isEmpty ? 'Please enter account name' : null;

  String? validateFatherName(String? value) =>
      value == null || value.isEmpty ? "Please enter father's name" : null;

  String? validateMotherName(String? value) =>
      value == null || value.isEmpty ? "Please enter mother's name" : null;

  String? validateMobileNumber(String? value) {
    if (value == null || value.trim().isEmpty) return 'Please enter mobile number';
    if (!RegExp(r'^(?:\+88)?01[3-9]\d{8}$').hasMatch(value)) {
      return 'Enter a valid mobile number';
    }
    return null;
  }

  String? validateVillage(String? value) =>
      value == null || value.isEmpty ? 'Please enter village name' : null;

  String? validateUnion(String? value) =>
      value == null || value.isEmpty ? 'Please enter union name' : null;

  String? validateAmount(String? value) {
    if (value == null || value.isEmpty) return 'Please enter amount';
    if (double.tryParse(value) == null) return 'Enter valid amount';
    final amount = double.parse(value);
    if (amount <= 0) return 'Amount must be greater than zero';
    return null;
  }

  bool get isFormValid {
    return accountNoController.text.isNotEmpty &&
        accountNameController.text.isNotEmpty &&
        fatherController.text.isNotEmpty &&
        motherController.text.isNotEmpty &&
        mobileController.text.isNotEmpty &&
        villageController.text.isNotEmpty &&
        unionController.text.isNotEmpty &&
        amountController.text.isNotEmpty &&
        validateAccountNo(accountNoController.text) == null &&
        validateAccountName(accountNameController.text) == null &&
        validateFatherName(fatherController.text) == null &&
        validateMotherName(motherController.text) == null &&
        validateMobileNumber(mobileController.text) == null &&
        validateVillage(villageController.text) == null &&
        validateUnion(unionController.text) == null &&
        validateAmount(amountController.text) == null;
  }

  void markAllFieldsTouched() {
    _fieldTouched.updateAll((_, __) => true);
    notifyListeners();
  }

  bool isFieldTouched(String fieldName) => _fieldTouched[fieldName] ?? false;

  void markFieldTouched(String fieldName) {
    _fieldTouched[fieldName] = true;
    notifyListeners();
  }

  Future<bool?> submitData( {required String txnId , required String posId}) async {
    markAllFieldsTouched();
    if (!isFormValid) return false;

    _isSubmitting = true;
    notifyListeners();

    try {
      final location = await getCurrentLocation();

      final requestData = {
        "BranchCode": userModel.branchCode,
        "UserId": userModel.userId,
        "posID": posId,
        "TxnID": txnId,
        "AccountNo": '${userModel.branchCode}-${accountNoController.text.trim()}',
        "AccountName": accountNameController.text.trim(),
        "FatherName": fatherController.text.trim(),
        "MotherName": motherController.text.trim(),
        "Village": villageController.text.trim(),
        "Union": unionController.text.trim(),
        "MobileNo": mobileController.text.trim(),
        "Amount": amountController.text.trim(),
        "Location": location,
      };

      final result = await authService.postCollectionInfoWithRetry(
        requestData: requestData,
        context: context!,
      );

      if (result == true || result == null) {
        clearForm();
      }

      return result;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  void clearForm() {
    accountNoController.clear();
    accountNameController.clear();
    fatherController.clear();
    motherController.clear();
    villageController.clear();
    unionController.clear();
    mobileController.clear();
    amountController.clear();

    _fieldTouched.updateAll((_, __) => false);
    notifyListeners();
  }

  @override
  void dispose() {
    accountNoController.dispose();
    accountNameController.dispose();
    fatherController.dispose();
    motherController.dispose();
    mobileController.dispose();
    villageController.dispose();
    unionController.dispose();
    amountController.dispose();
    super.dispose();
  }

  BuildContext? context;
}