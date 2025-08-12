import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:bank_pos/utils/constants/sizes.dart';
import 'package:bank_pos/utils/device/device_utility.dart';
import 'package:bank_pos/utils/constants/colors.dart';

class POSAppBar extends StatelessWidget implements PreferredSizeWidget {
  const POSAppBar({
    Key? key,
    this.title,
    this.leadingIcon,
    this.actions,
    this.leadingOnPressed,
  }) : super(key: key);

  final Widget? title;
  final IconData? leadingIcon;
  final List<Widget>? actions;
  final VoidCallback? leadingOnPressed;

  @override
  Widget build(BuildContext context) {
    final List<Widget> appBarActions =
    actions != null ? List.from(actions!) : [];

    appBarActions.add(
      Container(
        margin: const EdgeInsets.only(right: POSSizes.sm),
        decoration: const BoxDecoration(shape: BoxShape.circle,color: POSColors.primaryDark),
        child: IconButton(
          onPressed: () {},
          icon: const Icon(Iconsax.setting_2, color: POSColors.white),
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: POSSizes.sm),
      child: AppBar(
        automaticallyImplyLeading: false,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: const BoxDecoration(shape: BoxShape.circle,color: POSColors.primaryDark),
          child: IconButton(
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            icon: const Icon(Iconsax.user, color: POSColors.white),
          ),
        ),
        title: title,
        actions: appBarActions,
      ),
    );
  }


  @override
  Size get preferredSize => Size.fromHeight(POSDeviceUtils.getAppBarHeight());
}
