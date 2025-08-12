import 'package:flutter/material.dart';
import 'package:bank_pos/utils/constants/sizes.dart';
import '../../constants/colors.dart';

class POSAppBarTheme{
  POSAppBarTheme._();

  static const lightAppBarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
    iconTheme: IconThemeData(color: POSColors.black, size: POSSizes.iconMd),
    actionsIconTheme: IconThemeData(color: POSColors.black, size: POSSizes.iconMd),
    titleTextStyle: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600, color: POSColors.black),
  );
  static const darkAppBarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
    iconTheme: IconThemeData(color: POSColors.black, size: POSSizes.iconMd),
    actionsIconTheme: IconThemeData(color: POSColors.white, size: POSSizes.iconMd),
    titleTextStyle: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600, color: POSColors.white),
  );
}