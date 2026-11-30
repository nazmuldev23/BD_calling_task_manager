
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/constant/icons.dart';
import 'package:task_manager/constant/text.dart';
import 'package:task_manager/utls/custom_alert_dialog.dart';
import 'package:task_manager/utls/custom_textfield_widget.dart';
import 'package:task_manager/view/add_task/widget/custom_status_button.dart';
import 'package:task_manager/constant/strings.dart';
import 'package:task_manager/utls/custom_button.dart';
import 'package:task_manager/utls/custom_back_button.dart';

import '../../data/models/task_model.dart';
import '../../contorller/add_task_controller.dart';
import '../../contorller/all_task_controller.dart';

class AddTaskScreen extends StatefulWidget {
  final VoidCallback onBack;

  const AddTaskScreen({
    super.key,
    required this.onBack,
  });

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  String selectedStatus = 'pending';

  final AddTaskController addTaskController =
  Get.find<AddTaskController>();

  final AllTaskController allTaskController =
  Get.find<AllTaskController>();

  final TextEditingController titleController =
  TextEditingController();

  final TextEditingController descriptionController =
  TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  // Warning Dialog
  void _showWarning(String message) {
    Get.dialog(
      CustomAlertDialog(
        onConfirm: () => Get.back(),
        title: 'Warning',
        content: message,
        icon: Icon(AppIcons.warning),
        showCancelButton: false,
        confirmButtonText: 'OK',
      ),
    );
  }

  // Success Dialog
  void _showSuccess() {
    Get.dialog(
      CustomAlertDialog(
        onConfirm: () {
          Get.back();
          widget.onBack();
        },
        title: 'Success',
        content: 'Task created successfully!',
        icon: Image.asset(AppIcons.successful),
        showCancelButton: false,
        confirmButtonText: 'OK',
      ),
      barrierDismissible: false,
    );
  }

  // Save Task
  Future<void> _saveTask() async {
    final title = titleController.text.trim();
    final description = descriptionController.text.trim();

    // Validation
    if (title.isEmpty && description.isEmpty) {
      _showWarning('Please enter your title and description');
      return;
    }

    if (title.isEmpty) {
      _showWarning('Please enter your title');
      return;
    }

    if (description.isEmpty) {
      _showWarning('Please enter your description');
      return;
    }

    FocusScope.of(context).unfocus();

    // Convert API status value to enum
    final TaskStatus taskStatus =
    TaskStatus.fromApi(selectedStatus);

    // Call Create Task API
    final success = await addTaskController.addTask(
      title: title,
      description: description,
      status: taskStatus,
    );

    if (!mounted) return;

    if (success) {
      // Refresh Task List
      await allTaskController.fetchTasks();

      if (!mounted) return;

      // Clear TextFields
      titleController.clear();
      descriptionController.clear();

      // Reset Status
      setState(() {
        selectedStatus = 'pending';
      });

      // Show Success Dialog
      _showSuccess();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: MediumText(
          text: AppStrings.addTask,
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

            CustomTextField(
              controller: titleController,
              hint: 'e.g. Design Landing Page Header',
            ),

            MediumText(
              text: 'Description',
              fontWeight: FontWeight.w500,
              fontSize: 14,
              letterSpacing: 0,
            ),

            SizedBox(
              height: 80,
              child: CustomTextField(
                controller: descriptionController,
                hint:
                'e.g. Include logo, navigation, and CTA button with brand color',
              ),
            ),

            MediumText(
              text: 'Status',
              fontWeight: FontWeight.w500,
              fontSize: 14,
              letterSpacing: 0,
            ),

            StatusButton(
              selectedStatus: selectedStatus,
              onChanged: (value) {
                setState(() {
                  selectedStatus = value;
                });
              },
            ),

            CustomButton(
              text: 'Save Task',
              onTap: _saveTask,
            ),
          ],
        ),
      ),
    );
  }
}
