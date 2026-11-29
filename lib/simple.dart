
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/constant/icons.dart';
import 'package:task_manager/constant/text.dart';
import 'package:task_manager/utls/custom_alert_dialog.dart';
import 'package:task_manager/utls/custom_textfield_widget.dart';
import 'package:task_manager/view/main_screen/main_screen.dart';

import '../../utls/custom_back_button.dart';
import '../../constant/strings.dart';
import '../../utls/custom_button.dart';

class AddTaskScreen extends StatefulWidget {
  final VoidCallback onBack;

  const AddTaskScreen({super.key, required this.onBack});

  static const String name = '/add-task-screen';

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController titleController =
      TextEditingController();

  final TextEditingController descriptionController =
      TextEditingController();

  void _saveTask() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    Get.dialog(
      CustomAlertDialog(
        onConfirm: () {
          Get.back();

          Get.dialog(
            CustomAlertDialog(
              onConfirm: () {
                Get.offAll(() => MainScreen());
              },
              title: 'Success',
              content: 'Your task has been added successfully.',
              confirmButtonText: 'Ok',
              icon: Image.asset(AppIcons.successful),
              showCancelButton: false,
            ),
          );
        },
        title: 'Warning',
        content: 'Are you sure you want to Add this task?',
        icon: Icon(AppIcons.warning),
        showCancelButton: true,
      ),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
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
        child: Form(
          key: _formKey,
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
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter task title';
                  }

                  if (value.trim().length < 3) {
                    return 'Title must be at least 3 characters';
                  }

                  return null;
                },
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
                  hint: 'e.g. Include logo, navigation, and CTA button with brand color',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter task description';
                    }

                    if (value.trim().length < 5) {
                      return 'Description must be at least 5 characters';
                    }

                    return null;
                  },
                ),
              ),

              CustomButton(
                text: 'Save Task',
                onTap: _saveTask,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
