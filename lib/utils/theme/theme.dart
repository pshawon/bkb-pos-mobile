import 'package:flutter/material.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import 'package:bank_pos/utils/theme/custome_themes/text_theme.dart';
import 'package:bank_pos/utils/theme/custome_themes/chip_theme.dart';
import 'package:bank_pos/utils/theme/custome_themes/appbar_theme.dart';
import 'package:bank_pos/utils/theme/custome_themes/checkbox_theme.dart';
import 'package:bank_pos/utils/theme/custome_themes/bottom_sheet_theme.dart';
import 'package:bank_pos/utils/theme/custome_themes/elevated_button_theme.dart';
import 'package:bank_pos/utils/theme/custome_themes/outlined_button_theme.dart';
import 'package:bank_pos/utils/theme/custome_themes/text_field_theme.dart';

class POSAppTheme {
  POSAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    disabledColor: POSColors.grey,
    brightness: Brightness.light,
    primaryColor: POSColors.primary,
    textTheme: POSTextTheme.lightTextTheme,
    chipTheme: POSChipTheme.lightChipTheme,
    scaffoldBackgroundColor: POSColors.white,
    appBarTheme: POSAppBarTheme.lightAppBarTheme,
    checkboxTheme: POSCheckboxTheme.lightCheckboxTheme,
    bottomSheetTheme: POSBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: POSElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: POSOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: POSTextFormFieldTheme.lightInputDecorationTheme,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    disabledColor: POSColors.grey,
    brightness: Brightness.dark,
    primaryColor: POSColors.primary,
    textTheme: POSTextTheme.darkTextTheme,
    chipTheme: POSChipTheme.darkChipTheme,
    scaffoldBackgroundColor: POSColors.black,
    appBarTheme: POSAppBarTheme.darkAppBarTheme,
    checkboxTheme: POSCheckboxTheme.darkCheckboxTheme,
    bottomSheetTheme: POSBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: POSElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: POSOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: POSTextFormFieldTheme.darkInputDecorationTheme,
  );


}