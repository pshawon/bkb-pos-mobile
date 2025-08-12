import 'package:flutter/material.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import 'package:bank_pos/utils/constants/sizes.dart';
import 'package:bank_pos/common/widgets/report_send_dialog/tick_animation_success.dart';

class ReportSentDialog extends StatelessWidget {
  final String title;
  final String message;
  final Color tickColor;

  const ReportSentDialog({
    super.key,
     required this.title ,
     required this.message,
    required this.tickColor
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: POSColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
             TickAnimationSuccess(color: tickColor ),
            const SizedBox(height: POSSizes.spaceBtwItems),

            Text(
              title,
              style: TextStyle(
                fontSize: POSSizes.fontSizeLg,
                fontWeight: FontWeight.bold,
                color: POSColors.primary,
              ),
            ),
            const SizedBox(height: POSSizes.sm),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: POSSizes.fontSizeMd),
            ),
            const SizedBox(height: POSSizes.spaceBtwSections),

            SizedBox(
              width: double.infinity,
              child: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: POSColors.primary,
                  foregroundColor: POSColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(POSSizes.borderRadiusXLg),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: POSSizes.parallelButtonHeight),
                ),
                onPressed: () => Navigator.of(context).pop(),
                child: const Text(
                  'Close',
                  style: TextStyle(
                    fontSize: POSSizes.fontSizeSm,
                    fontWeight: FontWeight.bold,
                    color: POSColors.white,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
