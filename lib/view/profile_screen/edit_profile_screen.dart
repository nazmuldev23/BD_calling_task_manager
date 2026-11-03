import 'package:flutter/material.dart';
import 'package:task_manager/view/profile_screen/widgets/edit_profile_avatar.dart';
import '../../constant/strings.dart';
import '../../constant/text.dart';
import '../../utls/custom_back_button.dart';
import '../../utls/custom_button.dart';
import '../../utls/custom_textfield_widget.dart';

class EditProfileScreen extends StatefulWidget {

  final VoidCallback onBack;
  const EditProfileScreen({super.key, required this.onBack});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: MediumText(
          text: AppStrings.editProfile,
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
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: EditProfileAvatar(onCameraTap: (){})
            ),
            MediumText(text: 'First Name', fontWeight: FontWeight.w500, fontSize: 14, letterSpacing: 0),
            CustomTextField(hint: 'e.g. Kristin'),
            MediumText(text: 'Last Name', fontWeight: FontWeight.w500, fontSize: 14, letterSpacing: 0),
            CustomTextField(hint: 'e.g. Cooper'),
            MediumText(text: 'Email Address', fontWeight: FontWeight.w500, fontSize: 14, letterSpacing: 0),
            CustomTextField(hint: 'e.g. kristin.cooper@example.com'),
            MediumText(text: 'Address', fontWeight: FontWeight.w500, fontSize: 14, letterSpacing: 0),
            CustomTextField(hint: 'e.g. 1234 Elm Street, Springfield, IL'),
            CustomButton(text: 'Update', onTap: () {  },)
          ],
        ),
      ),
    );
  }
}
