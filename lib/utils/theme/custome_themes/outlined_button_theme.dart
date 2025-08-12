import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../constants/sizes.dart';

/* -- Light & Dark Outlined Button Themes -- */
class POSOutlinedButtonTheme {
  POSOutlinedButtonTheme._(); //To avoid creating instances


  /* -- Light Theme -- */
  static final lightOutlinedButtonTheme  = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      elevation: 0,
      foregroundColor: POSColors.dark,
      side: const BorderSide(color: POSColors.borderPrimary),
      textStyle: const TextStyle(fontSize: 16, color: POSColors.black, fontWeight: FontWeight.w600),
      padding: const EdgeInsets.symmetric(vertical: POSSizes.buttonHeight, horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(POSSizes.buttonRadius)),
    ),
  );

  /* -- Dark Theme -- */
  static final darkOutlinedButtonTheme = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: POSColors.light,
      side: const BorderSide(color: POSColors.borderPrimary),
      textStyle: const TextStyle(fontSize: 16, color: POSColors.textWhite, fontWeight: FontWeight.w600),
      padding: const EdgeInsets.symmetric(vertical: POSSizes.buttonHeight, horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(POSSizes.buttonRadius)),
    ),
  );
}
