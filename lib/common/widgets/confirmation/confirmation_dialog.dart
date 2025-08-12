import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';

class ConfirmationDialog extends StatelessWidget {
  final String title;
  final String content;
  final String confirmText;
  final String cancelText;
  final VoidCallback onConfirm;

  const ConfirmationDialog({
    super.key,
    required this.title,
    required this.content,
    required this.confirmText,
    required this.cancelText,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: POSColors.backgroundGray,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      contentPadding: const EdgeInsets.all(24),
      title: Text(title, style: const TextStyle(color: POSColors.primary)),
      content: SizedBox(
        width: 350,
        child: Text(content),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(
            cancelText,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: POSColors.error,
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            onConfirm(); // This must get triggered
          },
          child: Text(
            confirmText,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: POSColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}
