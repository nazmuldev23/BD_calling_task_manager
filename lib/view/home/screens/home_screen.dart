import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/view/home/widget/custom_task_card.dart';
import '../../../constant/text.dart';
import '../../../contorller/user_controller.dart';
import '../../../data/task_card_data.dart';
import '../widget/profile_avatar.dart';

class HomeScreen extends StatefulWidget {
  final Function({
  required String taskTitle,
  required String description,
  }) onTaskTap;

  const HomeScreen({
    super.key,
    required this.onTaskTap,
  });

  static const String name = '/home-screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  // Get User Controller
  final userController = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App Bar
      appBar: AppBar(
        title: Row(
          spacing: 10,
          children: [
            // Profile Avatar
            HomeProfileAvatar(),

            Column(
              spacing: 2.5,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() => MediumText(
                  text: 'Hello ${userController.firstName}',
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  letterSpacing: 0,
                )),
                SmallText(
                  text: 'Welcome to Task Manager',
                  fontSize: 12,
                  color: const Color(0xFF000000),
                ),
              ],
            ),
          ],
        ),
      ),

      // Task List
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MediumText(
                text: 'My Tasks',
                fontWeight: FontWeight.w500,
                fontSize: 18,
                letterSpacing: -0.2,
              ),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: taskData.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(
                      bottom: 12,
                    ),
                    child: CustomTaskCard(
                      onTap: () {
                        widget.onTaskTap(
                          taskTitle: taskData[index]['title']!,
                          description: taskData[index]['description']!,
                        );
                      },
                      title: taskData[index]['title']!,
                      description: taskData[index]['description']!,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
