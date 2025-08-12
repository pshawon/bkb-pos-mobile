import 'package:flutter/material.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import 'package:iconsax/iconsax.dart';
import 'package:bank_pos/utils/device/device_utility.dart';


class POSCircularContainer extends StatelessWidget {
  final Color backGroundColor;
  const POSCircularContainer({super.key, required this.backGroundColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,
      height: 400,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: backGroundColor,
      ),
    );
  }
}

class TopAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const TopAppBar({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Iconsax.arrow_left, color: POSColors.white),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: POSColors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              POSColors.primary,
              POSColors.primary,
            ],
            begin: Alignment.topLeft,
          ),
        ),
        child: Stack(
          children: [

            Positioned(
              top: -150,
              right: -250,
              child: POSCircularContainer(
                backGroundColor: POSColors.textWhite.withOpacity(0.1),
              ),
            ),
            Positioned(
              top: 100,
              right: -300,
              child: POSCircularContainer(
                backGroundColor: POSColors.textWhite.withOpacity(0.1),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(POSDeviceUtils.getAppBarHeight());
}