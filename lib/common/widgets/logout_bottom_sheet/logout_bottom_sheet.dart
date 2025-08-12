import 'package:flutter/material.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import 'package:bank_pos/utils/constants/sizes.dart';

class LogoutBottomSheet {
  static void show({
    required BuildContext context,
    required String title,
    required String confirmText,
    required String cancelText,
    required ButtonStyle confirmButtonStyle,
    required ButtonStyle cancelButtonStyle,
    required TextStyle confirmTextStyle,
    required TextStyle cancelTextStyle,
    required VoidCallback onConfirm,
    required VoidCallback onCancel,
  }) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: POSColors.white,
      builder: (BuildContext context) {
        return SafeArea(
          minimum: const EdgeInsets.fromLTRB(20, 0, 20, 40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: POSSizes.fontSizeMd,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),

              /// ========== Confirm Button ==========
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  style: confirmButtonStyle,
                  onPressed: () {
                    Navigator.of(context).pop();
                    onConfirm();
                  },
                  child: Text(
                    confirmText,
                    style: confirmTextStyle,
                  ),
                ),
              ),
              const SizedBox(height: POSSizes.md),

              /// ========== Cancel Button ==========
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  style: cancelButtonStyle,
                  onPressed: () {
                    Navigator.of(context).pop();
                    onCancel();
                  },
                  child: Text(
                    cancelText,
                    style: cancelTextStyle,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
