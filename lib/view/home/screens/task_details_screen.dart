
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/constant/icons.dart';
import 'package:task_manager/constant/text.dart';
import 'package:task_manager/view/home/widget/task_details_card.dart';
import 'package:task_manager/view/main_screen/main_screen.dart';

import '../../../constant/strings.dart';
import '../../../utls/custom_alert_dialog.dart';
import '../../../utls/custom_back_button.dart';

class TaskDetailsScreen extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  final String taskTitle;
  final String description;

  const TaskDetailsScreen({
    super.key,
    required this.onBack,
    required this.onDelete,
    required this.onEdit,
    required this.taskTitle,
    required this.description,
  });

  static const String name = '/task-details-screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: MediumText(
          text: AppStrings.taskDetails,
          fontWeight: FontWeight.w500,
          fontSize: 16,
          letterSpacing: -0.02,
        ),
        leadingWidth: 56,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Center(
            child: CustomBackButton(onBack: onBack),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: TaskDetailsCard(
          title: AppStrings.taskTitle,
          taskTitle: taskTitle,
          description: description,
          onDelete: (){
            Get.dialog(
              CustomAlertDialog(onConfirm: () {
                Get.dialog(
                  CustomAlertDialog(onConfirm: (){
                    Get.offAll(() => MainScreen());
                  }, title: 'Success', content: 'The task has been permanently removed.', icon: Image.asset(AppIcons.successful), showCancelButton: false,confirmButtonText: 'Ok',)
                );
              },title: 'Warning', content: 'Are you sure you want to delete this task?',icon: Icon(AppIcons.warning), showCancelButton: true,)
            );
          },
          onEdit: onEdit,
        ),
      ),
    );
  }
}
