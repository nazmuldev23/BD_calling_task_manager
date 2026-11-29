import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/constant/icons.dart';
import 'package:task_manager/constant/text.dart';
import 'package:task_manager/utls/custom_alert_dialog.dart';
import 'package:task_manager/utls/custom_textfield_widget.dart';
import 'package:task_manager/view/add_task/widget/custom_status_button.dart';
import 'package:task_manager/view/main_screen/main_screen.dart';
import '../../utls/custom_back_button.dart';
import '../../constant/strings.dart';
import '../../utls/custom_button.dart';

class AddTaskScreen extends StatefulWidget {
  final VoidCallback onBack;
  const AddTaskScreen({super.key, required this.onBack});


  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {

  String selectedStatus = 'pending';


  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();



  @override
  void dispose(){
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  Future<void> _saveTask() async {
    final title = titleController.text.trim();
    final description = descriptionController.text.trim();
    //title and description validation
    if (title.isEmpty && description.isEmpty) {
      Get.dialog(
        CustomAlertDialog(
          onConfirm: () => Get.back(),
          title: 'Warning',
          content: 'Please enter your title and description',
          icon: Icon(AppIcons.warning),
          showCancelButton: false,
          confirmButtonText: 'OK',
        ),
      );
      return;
    }
    //title validation
    if (title.isEmpty) {
      Get.dialog(
          CustomAlertDialog(
            onConfirm: () => Get.back(),
            title: 'Warning',
            content: 'Please enter your title',
            icon: Icon(AppIcons.warning),
            showCancelButton: false,
            confirmButtonText: 'Ok',
          )
      );
    }
    //description validation
    if (description.isEmpty) {
      Get.dialog(
          CustomAlertDialog(
            onConfirm: () => Get.back(),
            title: 'Warning',
            content: 'Please enter your description',
            icon: Icon(AppIcons.warning),
            showCancelButton: false,
            confirmButtonText: 'Ok',
          )
      );
    }

    FocusScope.of(context).unfocus();
    Get.dialog(
    CustomAlertDialog(
      onConfirm: () => Get.back(),
      title: 'Success',
      content: 'Task created successfully!',
      icon: Image.asset(AppIcons.successful),
      showCancelButton: false,
      confirmButtonText: 'OK',
    ),
  );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //app bar
      appBar: AppBar(
        centerTitle: true,
        //appbar title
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
                  onBack: widget.onBack
              )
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
                hint: 'e.g. Design Landing Page Header'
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
            CustomButton(text: 'Save Task', onTap: _saveTask),
          ],
        ),
      ),
    );
  }
}