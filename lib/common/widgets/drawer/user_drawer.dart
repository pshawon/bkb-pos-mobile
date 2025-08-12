import 'package:bank_pos/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import 'package:bank_pos/utils/constants/sizes.dart';

class UserDrawer extends StatelessWidget {
  final UserModel user;

   UserDrawer({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: POSColors.white,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: POSSizes.spaceBtwItems),

            /// ===== Centered Logo =====
            Center(
              child: Container(
                height: 80,
                width: 80,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/logos/bkb-logo-two.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            const SizedBox(height: POSSizes.spaceBtwItems),

            /// ================== Centered Bank Name =====================
            Center(
              child: Text(
                'BKB POS',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: POSColors.black,
                  fontSize: POSSizes.fontSizeXLg,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const Divider(color: POSColors.primary, thickness: 1),

            /// ========================= User Info ============================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: POSSizes.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _InfoTile(label: "Name", value: user.userName),
                  _InfoTile(label: "Pf No", value: user.pfNo),
                  _InfoTile(label: "User Id", value: user.userId),
                  _InfoTile(label: "Branch Name", value: user.branchName),
                  _InfoTile(label: "Branch Code", value: user.branchCode),
                  _InfoTile(label: "Region", value: user.region),
                  _InfoTile(label: "Division", value: user.division),

                ],
              ),
            ),

            const Spacer(),

            Padding(
              padding: const EdgeInsets.all(POSSizes.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: const [
                  Text("Developed by ICT Operation", style: TextStyle(color: Colors.black, fontSize: POSSizes.fontSizeSm)),
                  SizedBox(height: 4),
                  Text("© 2025 BKB", style: TextStyle(color: Colors.black, fontSize: POSSizes.fontSizeSm),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String label;
  final String value;

  const _InfoTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontSize: POSSizes.fontSizeSSm,
              color: POSColors.darkGrey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: POSSizes.fontSizeMd,
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Divider(),
        ],
      ),
    );
  }
}