import 'package:flutter/material.dart';
import 'package:bank_pos/utils/constants/colors.dart';

class POSCircularContainer extends StatelessWidget {
  const POSCircularContainer({
    super.key,
    this.child,
    this.width=400,
    this.height=400,
    this.radius=400,
    this.padding=0,
    this.backGroundColor= POSColors.white,
  });
  final double? width;
  final double? height;
  final double radius;
  final double padding;
  final Widget? child;
  final Color backGroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding:  EdgeInsets.all(padding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: POSColors.textWhite.withOpacity(0.1),
      ),
      child: child ,
    );
  }
}

