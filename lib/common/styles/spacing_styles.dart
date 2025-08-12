import 'package:flutter/cupertino.dart';
import 'package:bank_pos/utils/constants/sizes.dart';

class POSSpacingStyle {
  static const EdgeInsetsGeometry paddingWithAppBarHeight = EdgeInsets.only(
    top: POSSizes.appBarHeight,
    left: POSSizes.defaultSpace,
    bottom: POSSizes.defaultSpace,
    right: POSSizes.defaultSpace,
  );
}