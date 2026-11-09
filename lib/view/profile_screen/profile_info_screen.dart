
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as box;
import 'package:task_manager/view/profile_screen/widgets/info_section.dart';
import 'package:task_manager/view/profile_screen/widgets/profile_avatar.dart';

import '../../constant/colors.dart';
import '../../constant/strings.dart';
import '../../constant/text.dart';
import '../../contorller/user_controller.dart';
import '../../utls/custom_back_button.dart';

class ProfileInfoScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onEditProfileTap;

  const ProfileInfoScreen({
    super.key,
    required this.onBack,
    required this.onEditProfileTap,
  });

  static const String name = '/profile-screen';

  @override
  State<ProfileInfoScreen> createState() => _ProfileInfoScreenState();
}

class _ProfileInfoScreenState extends State<ProfileInfoScreen> {
  //get user info
  final userController = Get.find<UserController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: MediumText(
          text: AppStrings.myProfile,
          fontWeight: FontWeight.w500,
          fontSize: 16,
          letterSpacing: -0.02,
        ),
        leadingWidth: 56,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Center(
            child: CustomBackButton(
              onBack: widget.onBack,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: IconButton(
                onPressed: widget.onEditProfileTap,
                icon: Icon(
                  Icons.edit,
                  color: AppColors.primaryColor,
                  size: 14,
                ),
                style: IconButton.styleFrom(
                  backgroundColor: const Color(0xFFF5FAF0),
                  side: BorderSide(
                    color: AppColors.primaryColor,
                    width: 0.1,
                  ),
                  shape: const CircleBorder(),
                  fixedSize: const Size(30, 30),
                  padding: EdgeInsets.zero,
                  elevation: 3,
                  shadowColor: Colors.black.withOpacity(0.15),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 16,
          children: [
            Center(
              child: Column(
                children: [
                  ProfileAvatar(),
                  SizedBox(height: 10),
                  MediumText(
                    text: '${userController.firstName} ${userController.lastName}',
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                    letterSpacing: 0,
                  ),
                ],
              ),
            ),

            InfoSection(
              text: '${userController.firstName} ${userController.lastName}',
              icon: Icons.account_circle_outlined,
            ),

            InfoSection(
              text: userController.gmail,
              icon: Icons.alternate_email,
            ),

            InfoSection(
              text: userController.address,
              icon: Icons.add_location_alt_outlined,
            ),
          ],
        ),
      ),
    );
  }
}
