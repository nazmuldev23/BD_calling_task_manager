import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/utls/custom_alert_dialog.dart';
import 'package:task_manager/view/main_screen/main_screen.dart';

import '../../../constant/icons.dart';
import '../../../constant/strings.dart';
import '../../../constant/text.dart';
import '../../../utls/custom_back_button.dart';
import '../../../utls/custom_button.dart';
import '../../../utls/custom_textfield_widget.dart';

class EditTaskScreen extends StatefulWidget {

  final VoidCallback onBack;
  const EditTaskScreen({super.key, required this.onBack});

  static const String name = '/edit-task-screen';

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: MediumText(
          text: AppStrings.editTask,
          fontWeight: FontWeight.w500,
          fontSize: 16,
          letterSpacing: -0.02,
        ),
        leadingWidth: 56,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Center(child: CustomBackButton(onBack: (){Get.back();})),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 23,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MediumText(
              text: 'Task Title',
              fontWeight: FontWeight.w500,
              fontSize: 14,
              letterSpacing: 0,
            ),
            CustomTextField(hint: 'e.g. Design Landing Page Header'),
            MediumText(
              text: 'Description',
              fontWeight: FontWeight.w500,
              fontSize: 14,
              letterSpacing: 0,
            ),
            SizedBox(
              height: 80,
              child: CustomTextField(
                hint:
                    'e.g. Include logo, navigation, and CTA button with brand color',
              ),
            ),
            CustomButton(text: 'Update Task', onTap: (){
              Get.dialog(CustomAlertDialog(onConfirm: (){
                Get.dialog(CustomAlertDialog(onConfirm: (){
                  Get.offAll(MainScreen());
                }, title: 'Success', content: 'The task has been updated successfully.', icon: Image.asset(AppIcons.successful), showCancelButton: false,confirmButtonText: 'Ok',));
              }, title: 'Warning', content: 'Are you sure you want to update this task?', icon: Icon(AppIcons.warning), showCancelButton: true));
            }),
          ],
        ),
      ),
    );
  }
}
