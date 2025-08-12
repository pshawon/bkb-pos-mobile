import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import 'package:bank_pos/utils/constants/image_strings.dart';

class LoadingIndicatorView extends StatelessWidget {
  const LoadingIndicatorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ModalBarrier(
          dismissible: false,
          color: Colors.black54,
        ),
        // Centered spinner with logo
        Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Animated circular spinner
              const SizedBox(
                width: 80,
                height: 80,
                child: CircularProgressIndicator(
                  strokeWidth: 4,
                  valueColor: AlwaysStoppedAnimation<Color>(POSColors.primary),
                ),
              ),

              // Static logo in center
              Image(
                width: 60,
                height: 60,
                image: AssetImage(POSImages.lightAppLogo),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
