import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:task_manager/constant/images.dart';
import 'package:task_manager/view/profile_screen/help_and_support_screen.dart';
import 'package:task_manager/view/profile_screen/privacy_policy_screen.dart';
import 'package:task_manager/view/profile_screen/terms_and_condition_screen.dart';
import 'package:task_manager/view/profile_screen/widgets/menu_card.dart';
import 'package:task_manager/view/profile_screen/widgets/profile_avatar.dart';

import '../../constant/icons.dart';
import '../../constant/text.dart';
import '../../utls/custom_alert_dialog.dart';
import '../auth_screens/login_screen.dart';

class ProfileBar extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onProfileTap;
  final VoidCallback onAccountSettingTap;
  final VoidCallback onTermsTap;
  final VoidCallback onPrivacyPolicyTap;
  final VoidCallback onHelpAndSupportTap;


  const ProfileBar({
    super.key,
    required this.onBack,
    required this.onProfileTap,
    required this.onAccountSettingTap,
    required this.onTermsTap,
    required this.onPrivacyPolicyTap,
    required this.onHelpAndSupportTap,
  });

  static const String name = '/profile-bar';

  static const Color primaryColor = Color(0xFF84C000);
  static const Color backgroundColor = Color(0xFFF7F8F6);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // cover and Profile Image
            SizedBox(
              height: 195,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  // cover image
                  ClipPath(
                    clipper: HeaderClipper(),
                    child: Image.asset(
                      AppImages.profileScreenBg,
                      height: 150,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Profile avatar
                  Positioned(top: 84, child: ProfileAvatar()),
                ],
              ),
            ),

            // Menu Section
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  spacing: 15,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // My Profile
                    MenuCard(
                      text: 'My Profile',
                      onTap: onProfileTap,
                      icon: Icons.account_circle_outlined,
                      showArrow: true,
                    ),

                    // Account Setting
                    MenuCard(
                      text: 'Account Setting',
                      onTap: onAccountSettingTap,
                      icon: Icons.settings_outlined,
                      showArrow: true,
                    ),

                    MediumText(
                      text: 'More',
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      letterSpacing: 0,
                    ),

                    //Terms & Condition
                    MenuCard(
                      text: 'Terms & Condition',
                      onTap: onTermsTap,
                      icon: Icons.article_outlined,
                      showArrow: true,
                    ),

                    //Privacy policy
                    MenuCard(
                      text: 'Privacy policy',
                      onTap: onPrivacyPolicyTap,
                      icon: Icons.checklist,
                      showArrow: true,
                    ),
                    //Help/Support
                    MenuCard(
                      text: 'Help/Support',
                      onTap: onHelpAndSupportTap,
                      icon: Icons.help_outline,
                      showArrow: true,
                    ),

                    //Log Out

                    MenuCard(
                      text: 'Log Out',
                      onTap: () {
                        Get.dialog(
                          CustomAlertDialog(
                            onConfirm: () async {

                              // Remove Login Token
                              final box = GetStorage();
                              await box.remove('token');

                              // Close Warning Dialog
                              Get.back();

                              // Show Success Dialog
                              Get.dialog(
                                CustomAlertDialog(
                                  onConfirm: () {
                                    Get.offAll(() => LoginScreen());
                                  },
                                  title: 'Success',
                                  content: 'You have been logged out successfully.',
                                  icon: Image.asset(AppIcons.successful),
                                  showCancelButton: false,
                                  confirmButtonText: 'Ok',
                                ),
                                barrierDismissible: false,
                              );
                            },
                            title: 'Warning',
                            content: 'Are you sure you want to log out of your account?',
                            icon: Icon(AppIcons.warning),
                            showCancelButton: true,
                          ),
                        );
                      },
                      icon: Icons.logout,
                      showArrow: false,
                    ),

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.lineTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height * 0.62);

    path.quadraticBezierTo(
      size.width * 0.50,
      size.height * 1.20,
      0,
      size.height * 0.62,
    );

    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}
