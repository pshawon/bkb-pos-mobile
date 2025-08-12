import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../constants/sizes.dart';

/* -- Light & Dark Elevated Button Themes -- */
class POSElevatedButtonTheme {
  POSElevatedButtonTheme._(); //To avoid creating instances


  /* -- Light Theme -- */
  static final lightElevatedButtonTheme  = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: POSColors.light,
      backgroundColor: POSColors.primary,
      disabledForegroundColor: POSColors.darkGrey,
      disabledBackgroundColor: POSColors.buttonDisabled,
      side: const BorderSide(color: POSColors.primary),
      padding: const EdgeInsets.symmetric(vertical: POSSizes.buttonHeight),
      textStyle: const TextStyle(fontSize: 16, color: POSColors.textWhite, fontWeight: FontWeight.w600),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(POSSizes.buttonRadius)),
    ),
  );

  /* -- Dark Theme -- */
  static final darkElevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: POSColors.light,
      backgroundColor: POSColors.primary,
      disabledForegroundColor: POSColors.darkGrey,
      disabledBackgroundColor: POSColors.darkerGrey,
      side: const BorderSide(color: POSColors.primary),
      padding: const EdgeInsets.symmetric(vertical: POSSizes.buttonHeight),
      textStyle: const TextStyle(fontSize: 16, color: POSColors.textWhite, fontWeight: FontWeight.w600),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(POSSizes.buttonRadius)),
    ),
  );
}
