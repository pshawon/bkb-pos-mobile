import 'package:flutter/material.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import '../../constants/sizes.dart';

class POSTextFormFieldTheme {
  POSTextFormFieldTheme._();

  static InputDecorationTheme lightInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 3,
    prefixIconColor: POSColors.darkGrey,
    suffixIconColor: POSColors.darkGrey,
    // constraints: const BoxConstraints.expand(height: POSSizes.inputFieldHeight),
    labelStyle: const TextStyle().copyWith(fontSize: POSSizes.fontSizeMd, color: POSColors.darkGrey),
    hintStyle: const TextStyle().copyWith(fontSize: POSSizes.fontSizeSm, color: POSColors.darkGrey),
    errorStyle: const TextStyle().copyWith(fontStyle: FontStyle.normal),
    floatingLabelStyle: const TextStyle().copyWith(color: POSColors.darkGrey.withOpacity(0.8)),
    border: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(POSSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: POSColors.grey),
    ),
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(POSSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: POSColors.grey),
    ),
    focusedBorder:const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(POSSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: POSColors.primary),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(POSSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: POSColors.warning),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(POSSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 2, color: POSColors.warning),
    ),
  );

  static InputDecorationTheme darkInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 2,
    prefixIconColor: POSColors.darkGrey,
    suffixIconColor: POSColors.darkGrey,
    // constraints: const BoxConstraints.expand(height: POSSizes.inputFieldHeight),
    labelStyle: const TextStyle().copyWith(fontSize: POSSizes.fontSizeMd, color: POSColors.white),
    hintStyle: const TextStyle().copyWith(fontSize: POSSizes.fontSizeSm, color: POSColors.white),
    floatingLabelStyle: const TextStyle().copyWith(color: POSColors.white.withOpacity(0.8)),
    border: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(POSSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: POSColors.darkGrey),
    ),
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(POSSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: POSColors.darkGrey),
    ),
    focusedBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(POSSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: POSColors.white),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(POSSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: POSColors.warning),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(POSSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 2, color: POSColors.warning),
    ),
  );
}
