
import 'package:flutter/material.dart';
import 'package:task_manager/constant/text.dart';
import 'package:task_manager/view/home/widget/task_details_card.dart';

import '../../../constant/strings.dart';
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
          onDelete: onDelete,
          onEdit: onEdit,
        ),
      ),
    );
  }
}
