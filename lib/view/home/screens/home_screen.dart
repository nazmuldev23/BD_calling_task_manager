import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/contorller/all_task_controller.dart';
import 'package:task_manager/view/home/widget/custom_task_card.dart';

import '../../../constant/colors.dart';
import '../../../constant/text.dart';
import '../../../contorller/user_controller.dart';
import '../../../data/models/task_model.dart';
import '../widget/customLoader.dart';
import '../widget/profile_avatar.dart';

class HomeScreen extends StatefulWidget {
  final Function({
  required String taskTitle,
  required String description,
  required TaskModel task,
  }) onTaskTap;

  const HomeScreen({super.key, required this.onTaskTap});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final userController = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    final AllTaskController taskController = Get.find<AllTaskController>();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 10,
          children: [
            HomeProfileAvatar(),

            Column(
              spacing: 2.5,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MediumText(
                  text: 'Hello ${userController.firstName}',
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  letterSpacing: 0,
                ),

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

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                MediumText(
                  text: 'My Tasks',
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                  letterSpacing: -0.2,
                ),

                const SizedBox(width: 8),

                Obx(
                  () => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${taskController.totalRecords.value}',
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Obx(() {
              if (taskController.isLoading.value ) {
                return const Center(child: CustomLoader(size: 30));
              }

              return RefreshIndicator(
                color: AppColors.primaryColor,
                displacement: 50,
                onRefresh: () => taskController.fetchTasks(),
                child: taskController.tasks.isEmpty
                    ? const _EmptyTasks()
                    : NotificationListener<ScrollNotification>(
                        onNotification: (notification) {
                          if (notification.metrics.extentAfter < 300) {
                            taskController.loadMore();
                          }
                          return false;
                        },
                        child: ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                          itemCount:
                              taskController.tasks.length +
                              (taskController.hasNext.value ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index == taskController.tasks.length) {
                              return const Padding(
                                padding: EdgeInsets.symmetric(vertical: 16),
                                child: CustomLoader(size: 30),
                              );
                            }

                            final task = taskController.tasks[index];

                            // No unnecessary Obx here
                            return CustomTaskCard(
                              title: task.title,
                              content: task.content,
                              status: task.status,
                              onTap: () {
                                widget.onTaskTap(
                                  taskTitle: task.title,
                                  description: task.content,
                                  task: task,
                                );
                              },
                            );
                          },
                        ),
                      ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _EmptyTasks extends StatelessWidget {
  const _EmptyTasks();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 40),
      children: [
        const SizedBox(height: 80),

        Icon(Icons.task_alt, size: 44, color: AppColors.primaryColor),

        const SizedBox(height: 5),

        const Text(
          'No tasks yet',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),

        const SizedBox(height: 8),

        const Text(
          'Tap "Add Task" below to create your first task.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}
