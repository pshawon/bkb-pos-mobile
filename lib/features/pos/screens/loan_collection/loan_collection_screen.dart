import 'package:flutter/material.dart';
import 'package:bank_pos/common/widgets/appbar/top_appbar_common.dart';
import 'package:bank_pos/utils/constants/sizes.dart';
import 'package:bank_pos/utils/constants/text_strings.dart';
import 'package:bank_pos/common/widgets/logout_bottom_sheet/logout_bottom_sheet.dart';
import 'package:bank_pos/common/widgets/report_send_dialog/report_sent_dialogue_with_print.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import 'package:bank_pos/models/user_model.dart';
import 'package:provider/provider.dart';
import 'package:bank_pos/service/auth_service.dart';
import 'package:bank_pos/viewmodels/loan_collection_view_model.dart';
import 'package:bank_pos/common/widgets/loading_overlay/loading_overlay_widget.dart';
import 'package:bank_pos/utils/helpers/generate_pos_id.dart';

class LoanCollectionScreen extends StatelessWidget {
  final UserModel userModel;

  const LoanCollectionScreen({super.key, required this.userModel});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:
          (context) => LoanCollectionViewModel(
            userModel: userModel,
            authService: AuthService(),
          )..context = context,
      child: const LoanCollectionView(),
    );
  }
}

class LoanCollectionView extends StatelessWidget {
  const LoanCollectionView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<LoanCollectionViewModel>(context);
    return LoadingOverlay(
      isLoading: viewModel.showLoading,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: const TopAppBar(title: 'Loan Collection'),
          resizeToAvoidBottomInset: true,
          body: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(
              POSSizes.spaceBtwItems,
              POSSizes.defaultSpace,
              POSSizes.spaceBtwItems,
              POSSizes.defaultSpace,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: viewModel.accountNoController,
                  decoration: InputDecoration(
                    labelText: 'Account Number',
                    prefixText: '${viewModel.userModel.branchCode}-',
                    errorText: viewModel.isFieldTouched('accountNo') ? viewModel.validateAccountNo(viewModel.accountNoController.text) : null
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (value) => viewModel.markFieldTouched('accountNo'),
                ),

                const SizedBox(height: POSSizes.spaceBtwInputFields),

                TextFormField(
                  controller: viewModel.accountNameController,
                  decoration: InputDecoration(
                    labelText: 'A/C Name',
                    errorText: viewModel.isFieldTouched('accountName') ? viewModel.validateAccountName(viewModel.accountNameController.text) : null),
                  onChanged: (value) => viewModel.markFieldTouched('accountName'),
                ),

                const SizedBox(height: POSSizes.spaceBtwInputFields),

                TextFormField(
                  controller: viewModel.fatherController,
                  decoration: InputDecoration(
                    labelText: "Father's Name",
                    errorText: viewModel.isFieldTouched('father') ? viewModel.validateFatherName( viewModel.fatherController.text) : null
                  ),
                  onChanged: (value) => viewModel.markFieldTouched('father'),
                ),

                const SizedBox(height: POSSizes.spaceBtwInputFields),

                TextFormField(
                  controller: viewModel.motherController,
                  decoration: InputDecoration(
                    labelText: "Mother's Name",
                    errorText: viewModel.isFieldTouched('mother') ? viewModel.validateMotherName(viewModel.motherController.text) : null
                  ),
                  onChanged: (value) => viewModel.markFieldTouched('mother'),
                ),

                const SizedBox(height: POSSizes.spaceBtwInputFields),

                TextFormField(
                  controller: viewModel.mobileController,
                  decoration: InputDecoration(
                    labelText: 'Mobile Number',
                    errorText: viewModel.isFieldTouched('mobile') ? viewModel.validateMobileNumber(viewModel.mobileController.text) : null
                  ),
                  keyboardType: TextInputType.phone,
                  onChanged: (value) => viewModel.markFieldTouched('mobile'),
                ),

                const SizedBox(height: POSSizes.spaceBtwInputFields),

                TextFormField(
                  controller: viewModel.villageController,
                  decoration: InputDecoration(
                    labelText: 'Village',
                    errorText: viewModel.isFieldTouched('village') ? viewModel.validateVillage(viewModel.villageController.text) : null
                  ),
                  onChanged: (value) => viewModel.markFieldTouched('village'),
                ),

                const SizedBox(height: POSSizes.spaceBtwInputFields),

                TextFormField(
                  controller: viewModel.unionController,
                  decoration: InputDecoration(
                    labelText: 'Union',
                    errorText: viewModel.isFieldTouched('union') ? viewModel.validateUnion(viewModel.unionController.text) : null
                  ),
                  onChanged: (value) => viewModel.markFieldTouched('union'),
                ),

                const SizedBox(height: POSSizes.spaceBtwInputFields),

                TextFormField(
                  controller: viewModel.amountController,
                  decoration: InputDecoration(
                    labelText: 'Amount',
                    errorText: viewModel.isFieldTouched('amount') ? viewModel.validateAmount(viewModel.amountController.text) : null
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (value) => viewModel.markFieldTouched('amount'),
                ),

              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(POSSizes.spaceBtwItems),
            child: SafeArea(
              child: SizedBox(
                width: double.infinity,
                height: 57,
                child: ElevatedButton(
                  onPressed:
                      viewModel.isSubmitting || !viewModel.isFormValid
                          ? null
                          : () {
                            final amount = viewModel.amountController.text.trim();
                            final accountNumber = '${viewModel.userModel.branchCode}-${viewModel.accountNoController.text.trim()}';
                            final confirmationTitle = 'Credited A/C : $accountNumber with $amount ?';
                            final mobile = viewModel.mobileController.text.trim();
                            final accountName = viewModel.accountNameController.text.trim();
                            final fatherName = viewModel.fatherController.text.trim();
                            final motherName = viewModel.motherController.text.trim();
                            final TxnId = DateTime.now().millisecondsSinceEpoch.toString();
                            final union = viewModel.unionController.text.trim();
                            final village = viewModel.villageController.text.trim();


                            LogoutBottomSheet.show(
                              context: context,
                              title: confirmationTitle,
                              confirmText: 'YES',
                              cancelText: 'No',
                              confirmButtonStyle: TextButton.styleFrom(
                                backgroundColor: POSColors.primary,
                                foregroundColor: POSColors.white,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                              ),
                              cancelButtonStyle: TextButton.styleFrom(
                                backgroundColor: POSColors.white,
                                foregroundColor: POSColors.primary,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                side: const BorderSide(
                                  color: POSColors.logoutButton,
                                  width: 2,
                                ),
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
                                viewModel.setShowLoading(true);
                                final posId = await generatePosID();
                                final result = await viewModel.submitData(txnId: TxnId, posId : posId);
                                viewModel.setShowLoading(false);
                                if (result == true || result == null) {
                                  String title =
                                      result == true
                                          ? 'Success!'
                                          : 'Saved Offline';
                                  String message =
                                      result == true
                                          ? 'Data submitted successfully'
                                          : 'Data saved to local successfully';

                                  bool isOnline = result == true ? true : false;

                                  if (context.mounted) {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder:
                                            (_) => ReportSentScreenWithPrint(
                                              title: title,
                                              message: message,
                                              submittedData: {
                                                "AccountNo": accountNumber,
                                                "Amount": amount,
                                                "MobileNo": mobile,
                                                "AccountName": accountName,
                                                "FatherName" : fatherName,
                                                "MotherName" : motherName,
                                                "TxnId" : TxnId,
                                                "PosId" : posId,
                                                "Village" : village,
                                                "Union" : union,

                                              },
                                              animationType : isOnline,
                                              showAnimation: true,
                                              onClose: viewModel.clearForm,
                                            ),
                                      ),
                                    );
                                  }
                                } else {
                                  if (context.mounted) {
                                    showDialog(
                                      context: context,
                                      builder:
                                          (context) => const AlertDialog(
                                            title: Text('Failed'),
                                            content: Text('Could not submit data. Please try again.'),
                                          ),
                                    );
                                  }
                                }
                              },
                              onCancel: () => Navigator.pop(context),
                            );
                          },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        viewModel.isFormValid
                            ? POSColors.primary
                            : POSColors.primary.withOpacity(0.6),
                  ),
                  child: Text(POSTexts.submit),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
