import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_manager/constant/icons.dart';
import 'package:task_manager/view/profile_screen/widgets/menu_card.dart';
import '../../constant/strings.dart';
import '../../constant/text.dart';
import '../../utls/custom_alert_dialog.dart';
import '../../utls/custom_back_button.dart';

class AccountSettingScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onAccountSettingTap;
  final VoidCallback onChangePasswordTap;


  const AccountSettingScreen({
    super.key,
    required this.onBack,
    required this.onAccountSettingTap,
    required this.onChangePasswordTap
  });

  static const String name = '/profile-screen';

  @override
  State<AccountSettingScreen> createState() => _AccountSettingScreenState();
}

class _AccountSettingScreenState extends State<AccountSettingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: MediumText(
          text: AppStrings.accountSetting,
          fontWeight: FontWeight.w500,
          fontSize: 16,
          letterSpacing: -0.02,
        ),
        leadingWidth: 56,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Center(child: CustomBackButton(onBack: widget.onBack)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 10,
          children: [
            //change password section
            MenuCard(
              text: 'Change Password',
              icon: Icons.lock_open_outlined,
              showArrow: true,
              onTap: widget.onChangePasswordTap,
            ),
            //delete account section
            GestureDetector(
              onTap: (){
                Get.dialog(
                  CustomAlertDialog(onConfirm: () {
                    Get.dialog(
                      CustomAlertDialog(onConfirm: (){}, title: 'Success', content: 'Your account has been permanently delete please sign Up', icon: Image.asset(AppIcons.successful), showCancelButton: false,confirmButtonText: 'Ok',),
                    );
                  },title: 'Warning', content: 'Do you want delete your account permanently', icon: Icon(AppIcons.warning), showCancelButton: true)
                );
              },
              child: Container(
                height: 49,
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      spreadRadius: 1,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.account_circle_outlined, size: 19, color: Color(0xFFFF0000)),

                    const SizedBox(width: 20),

                    Text(
                      'Delete Account',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFFFF0000)
                      ),
                    ),

                    const Spacer(),
                    Icon(Icons.chevron_right,size:19,color: Color(0xFFFF0000),)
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
