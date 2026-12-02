
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/constant/icons.dart';
import 'package:task_manager/constant/text.dart';
import 'package:task_manager/contorller/delete_task_controller.dart';
import 'package:task_manager/data/models/task_model.dart';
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
  final TaskModel task;

  const TaskDetailsScreen({
    super.key,
    required this.onBack,
    required this.onDelete,
    required this.onEdit,
    required this.taskTitle,
    required this.description,
    required this.task,
  });

  void _deleteTask(DeleteTaskController controller,
      TaskModel task) {
    Get.dialog(
        CustomAlertDialog(
            onConfirm: () async {
              Get.back();

              final deleted = await controller.deleteTask(
                  task.id, onSuccess: () {
                    onBack();
                  });

              if (deleted) {
                // Success dialog দেখানোর পর HomeScreen-এ ফেরার ব্যবস্থা
              }
            },
            title: 'Warning',
            content: 'Are you sure you want to delete this task?',
            icon: Icon(AppIcons.warning),
            showCancelButton: true
        )
    );
  }

  @override
  Widget build(BuildContext context) {
    final DeleteTaskController deleteTaskController =
        Get.find<DeleteTaskController>();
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
          onDelete: () => _deleteTask(deleteTaskController,task),
          onEdit: onEdit,
        ),
      ),
    );
  }
}
