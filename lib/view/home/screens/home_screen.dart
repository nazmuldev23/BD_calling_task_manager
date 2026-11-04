import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:task_manager/view/home/screens/edit_task_screen.dart';
import 'package:task_manager/view/home/screens/task_details_screen.dart';
import 'package:task_manager/view/home/widget/custom_task_card.dart';

import '../../../constant/text.dart';
import '../../../data/task_card_data.dart';
import '../widget/profile_avatar.dart';

class HomeScreen extends StatefulWidget {
  final Function({required String taskTitle, required String description})
  onTaskTap;

  const HomeScreen({super.key, required this.onTaskTap});

  static const String name = '/home-screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //app bar
      appBar: AppBar(
        title: Row(
          spacing: 10,
          children: [
            //pri avatar
            HomeProfileAvatar(),
            Column(
              spacing: 2.5,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MediumText(
                  text: 'Hello Mojahid',
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  letterSpacing: 0,
                ),
                SmallText(
                  text: 'Welcome to Task Manager',
                  fontSize: 12,
                  color: Color(0xFF000000),
                ),
              ],
            ),
          ],
        ),
      ),
      //task list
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
                    padding: const EdgeInsets.only(bottom: 12),
                    child: CustomTaskCard(
                      //move to task details screen
                      onTap: () {
                        Get.to(() => TaskDetailsScreen(
                            taskTitle: taskData[index]['title']!,
                            description: taskData[index]['description']!,
                            onBack: () {
                              Get.back();//back to home screen
                            },
                            onDelete: () {},//show alert dialog
                            onEdit: () {
                              Get.to(
                                () => EditTaskScreen(
                                  onBack: () {
                                    Get.back();//back to task details screen
                                  },
                                ),
                              );
                            },
                          ),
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
