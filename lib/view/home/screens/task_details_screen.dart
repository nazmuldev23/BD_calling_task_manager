import 'package:flutter/material.dart';
import 'package:task_manager/constant/text.dart';

import '../../../constant/strings.dart';
import '../../../utls/custom_back_button.dart';

class TaskDetailsScreen extends StatefulWidget {
  final VoidCallback onBack;

  const TaskDetailsScreen({super.key, required this.onBack});
  static const String name = '/task-details-screen';

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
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
          child: Center(child: CustomBackButton(onBack:  widget.onBack )),
        ),
      ),

    );
  }
}
