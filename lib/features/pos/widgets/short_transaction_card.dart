import 'package:flutter/material.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import 'package:bank_pos/utils/constants/sizes.dart';
import 'package:bank_pos/features/pos_printing/transaction_print.dart';

class TransactionCardController {
  final List<_TransactionCardState> _registeredCards = [];

  void register(_TransactionCardState card) {
    _registeredCards.add(card);
  }

  void unregister(_TransactionCardState card) {
    _registeredCards.remove(card);
  }

  void expandOnly(_TransactionCardState cardToExpand) {
    for (var card in _registeredCards) {
      if (card != cardToExpand && card.mounted) {
        card.collapse();
      }
    }
  }
}

class TransactionCard extends StatefulWidget {
  final String transactionId;
  final String posId;
  final String userName;
  final String transactionTime;
  final String branchName;
  final String branchCode;
  final String accountName;
  final String accountNumber;
  final String mobileNumber;
  final String transactionDate;
  final String amount;
  final String fatherName;
  final String motherName;
  final String village;
  final String union;
  final TransactionCardController controller;

  const TransactionCard({
    super.key,
    required this.transactionId,
    required this.posId,
    required this.userName,
    required this.transactionTime,
    required this.branchName,
    required this.branchCode,
    required this.accountName,
    required this.accountNumber,
    required this.mobileNumber,
    required this.transactionDate,
    required this.amount,
    required this.fatherName,
    required this.motherName,
    required this.village,
    required this.union,
    required this.controller,
  });

  @override
  State<TransactionCard> createState() => _TransactionCardState();
}

class _TransactionCardState extends State<TransactionCard> {
  bool _expanded = false;

  @override
  void initState() {
    super.initState();
    widget.controller.register(this);
  }

  @override
  void dispose() {
    widget.controller.unregister(this);
    super.dispose();
  }

  void collapse() {
    if (_expanded && mounted) {
      setState(() => _expanded = false);
    }
  }

  void _onPrintTap() {
    if (!mounted) return;

    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        // Use a Builder to get a fresh context for the dialog
        return Builder(
          builder: (BuildContext freshContext) {
            return AlertDialog(
              title: const Text('Print Confirmation'),
              content: const Text('Are you sure you want to print?'),
              actions: [
                TextButton(
                  onPressed: () {
                    if (Navigator.of(freshContext).canPop()) {
                      Navigator.of(freshContext).pop();
                    }
                  },
                  child: const Text('No'),
                ),
                TextButton(
                  onPressed: () async {
                    await ThermalPrinterHelper.printThermal(
                      context: freshContext,
                      transactionId: widget.transactionId,
                      posId: widget.posId,
                      transactionTime: widget.transactionTime,
                      transactionDate: widget.transactionDate,
                      accountName: widget.accountName,
                      accountNumber: widget.accountNumber,
                      mobileNumber: widget.mobileNumber,
                      fatherName: widget.fatherName,
                      motherName: widget.motherName,
                      village: widget.village,
                      union: widget.union,
                      amount: widget.amount,
                    );
                    if (Navigator.of(freshContext).canPop()) {
                      Navigator.of(freshContext).pop();
                    }
                  },
                  child: const Text('Yes'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget buildText(String title, String value) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(value, textAlign: TextAlign.center),
        const SizedBox(height: 6),
      ],
    );
  }

  Widget verticalDivider() {
    return Container(
      width: 1,
      height: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      color: POSColors.black.withOpacity(0.2),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.controller.expandOnly(this);
        if (mounted) {
          setState(() => _expanded = !_expanded);
        }
      },
      child: Card(
        color: POSColors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(POSSizes.borderRadiusMd),
          side: BorderSide(
            color: _expanded ? POSColors.primary : Colors.transparent,
            width: 2,
          ),
        ),
        margin: const EdgeInsets.all(4),
        child: Padding(
          padding: const EdgeInsets.only(top: 4, left: 4, right: 4, bottom: 8),
          child: Stack(
            children: [
              Positioned(
                top: 0,
                right: 0,
                child: GestureDetector(
                  onTap: () {
                    widget.controller.expandOnly(this);
                    if (mounted) {
                      setState(() => _expanded = true);
                      _onPrintTap();
                    }
                  },
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: const BoxDecoration(
                      color: Color(0xFFEFF3F3),
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(16),
                        bottomLeft: Radius.circular(30),
                      ),
                    ),
                    child: const Center(
                      child: Icon(Icons.print, color: POSColors.primary, size: POSSizes.fontSizeXLg),
                    ),
                  ),
                ),
              ),
              Column(
                children: [
                  const SizedBox(height: 8),
                  IntrinsicHeight(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              buildText("Account Name", widget.accountName),
                              buildText("Account Number", widget.accountNumber),
                              if (_expanded) ...[
                                buildText("Mobile No.", widget.mobileNumber),
                                buildText("Trx Date", widget.transactionDate),
                                buildText("Father", widget.fatherName),
                                buildText("Mother", widget.motherName),
                              ],
                            ],
                          ),
                        ),
                        verticalDivider(),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              buildText("Trx ID", widget.transactionId),
                              buildText("Trx Time", widget.transactionTime),
                              if (_expanded) ...[
                                buildText("Br. Name", widget.branchName),
                                buildText("Br. Code", widget.branchCode),
                                buildText("Village", widget.village),
                                buildText("Union", widget.union),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F4F4),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text( "Amount: ",
                          style: TextStyle(
                            fontSize: POSSizes.fontSizeSm,
                            color: Colors.black87,
                          ),
                        ),
                        Text(widget.amount,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: POSSizes.fontSizeMd,
                            color: POSColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}