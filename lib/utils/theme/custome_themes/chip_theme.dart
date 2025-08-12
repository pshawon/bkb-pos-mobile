import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class POSChipTheme {
  POSChipTheme._();

  static ChipThemeData lightChipTheme = ChipThemeData(
    disabledColor: POSColors.grey.withOpacity(0.4),
    labelStyle: const TextStyle(color: POSColors.black),
    selectedColor: POSColors.primary,
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    checkmarkColor: POSColors.white,
  );

  static ChipThemeData darkChipTheme = const ChipThemeData(
    disabledColor: POSColors.darkerGrey,
    labelStyle: TextStyle(color: POSColors.white),
    selectedColor: POSColors.primary,
    padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    checkmarkColor: POSColors.white,
  );
}
