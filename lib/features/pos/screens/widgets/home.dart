import 'package:bank_pos/common/widgets/appbar/appbar.dart';
import 'package:bank_pos/models/user_model.dart';
import 'package:bank_pos/routes/app_routes.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:bank_pos/common/widgets/custome_shapes/containers/primary_header_container.dart';
import 'package:iconsax/iconsax.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:bank_pos/utils/constants/sizes.dart';
import 'package:bank_pos/common/widgets/logout_bottom_sheet/logout_bottom_sheet.dart';
import 'package:bank_pos/features/authentication/screens/login/login.dart';
import 'package:bank_pos/common/widgets/drawer/user_drawer.dart';
import 'package:provider/provider.dart';
import 'package:bank_pos/provider/auth_provider.dart';

class HomeScreen extends StatelessWidget {
  final UserModel user;

  HomeScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: UserDrawer(user: user),
      body: Column(
        children: [
          /// Scrollable content
          Expanded(
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height,
                ),
                child: Column(
                  children: [
                    /// Header + Background
                    Stack(
                      children: [
                        Positioned.fill(
                          child: Opacity(
                            opacity: 0.2,
                            child: SvgPicture.asset('assets/svgs/homeBackground.svg', fit: BoxFit.cover),
                          ),
                        ),
                        POSPrimaryHeaderContainer(
                          child: Column(
                            children: [
                              POSAppBar(
                                title: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(user.userName,
                                      style: Theme.of(context).textTheme.headlineSmall!.apply(color: POSColors.white)),
                                    Text(user.branchCode, style: Theme.of(context).textTheme.labelMedium!.apply(color: POSColors.grey)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    /// Home Buttons
                    Transform.translate(
                      offset: const Offset(0, -15),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                          children: [
                            /// Full-width Loan Collection
                            _buildActionButton("Loan Collection", Iconsax.money_send, POSColors.primary,
                                  () { AppRoutes.goToLoanCollection(context, user); },
                              isFullWidth: true,
                            ),
                            const SizedBox(height: 20),

                            /// App Record and Daily Report
                            Row(
                              children: [
                                Expanded(
                                  child: _buildActionButton("App Record", Iconsax.data, Colors.purple,
                                        () { AppRoutes.goToAppRecord(context, user.userId); } ),
                                ),
                                const SizedBox(width: 20),

                                Expanded(
                                  child: _buildActionButton("Daily Report", Iconsax.money_time5, Colors.orange,
                                        () { AppRoutes.goToDailyReport(context);},
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),

                            /// Full-width Pending Sync
                            _buildActionButton("Pending Sync", Iconsax.paperclip, Colors.brown,
                                   () { AppRoutes.goToPendingSync(context, user); },
                              isFullWidth: true,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          /// Logout Button at the Bottom
          SafeArea(
            minimum: const EdgeInsets.fromLTRB(16,0,16,16),
            child: _buildWideButton("Logout", Iconsax.logout_1, () {
              LogoutBottomSheet.show(
                context: context,
                title: 'Are you sure you want to logout?',
                confirmText: 'Logout',
                cancelText: 'Cancel',
                confirmButtonStyle: TextButton.styleFrom(
                  backgroundColor: POSColors.logoutButton,
                  foregroundColor: POSColors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                cancelButtonStyle: TextButton.styleFrom(
                  backgroundColor: POSColors.white,
                  foregroundColor: POSColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: POSColors.primary, width: 2),
                ),
                confirmTextStyle: const TextStyle(
                  fontSize: POSSizes.fontSizeMd,
                  fontWeight: FontWeight.bold,
                  color: POSColors.white,
                ),
                cancelTextStyle: const TextStyle(
                  fontSize: POSSizes.fontSizeMd,
                  color: POSColors.black,
                ),
                onConfirm: () async {
                  final authProvider =
                  Provider.of<AuthProvider>(context, listen: false);
                  final success = await authProvider.logout();

                  if (success && context.mounted) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                          (route) => false,
                    );
                  } else if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Logout failed. Please try again.') ),
                    );
                  }
                },
                onCancel: () {},
              );
            }),
          ),
        ],
      ),
    );
  }

  /// Reusable Action Button
  Widget _buildActionButton(
      String title,
      IconData icon,
      Color color,
      VoidCallback onTap, {
        bool isFullWidth = false,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: isFullWidth ? double.infinity : null,
        height: 148,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(POSSizes.borderRadiusMd),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: POSSizes.iconHome),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: POSSizes.fontSizeMd,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Wide Logout Button
  Widget _buildWideButton(
      String title, IconData icon, VoidCallback onPressed) {
    return Padding(padding: const EdgeInsets.symmetric(vertical: 10.0),
    child:  ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: POSColors.logoutButton,
        foregroundColor: POSColors.logoutButton,
        padding: const EdgeInsets.symmetric(vertical: POSSizes.buttonHeight),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(POSSizes.buttonRadius),
        ),
        side: const BorderSide(color: POSColors.logoutButton),
        overlayColor: Colors.redAccent.withOpacity(0.2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: POSSizes.fontSizeMd,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    ),
    );
  }
}
