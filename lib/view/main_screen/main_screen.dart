
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/view/profile_screen/profile_screen.dart';
import 'package:task_manager/view/profile_screen/profile_info_screen.dart';

import '../../contorller/add_task_controller.dart';
import '../../contorller/all_task_controller.dart';
import '../../contorller/delete_task_controller.dart';
import '../../data/models/task_model.dart';

import '../add_task/add_task_screen.dart';
import '../bottom_nav_bar/custom_bottom_nav_bar.dart';
import '../home/screens/home_screen.dart';
import '../home/screens/task_details_screen.dart';
import '../profile_screen/account_setting_screen.dart';
import '../profile_screen/change_password_screen.dart';
import '../profile_screen/edit_profile_screen.dart';
import '../profile_screen/help_and_support_screen.dart';

class MainScreen extends StatefulWidget {
  static const String name = '/main-screen';

  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  @override
  void initState() {
    super.initState();

    Get.put(AddTaskController());
    Get.put(AllTaskController());
    Get.put(DeleteTaskController());
    Get.put(DeleteTaskController());
  }

  int currentIndex = 0;

  Widget? detailsScreen;

  // Previous Screen Tracking
  String previousScreen = '';

  // Open Task Details
  void openTaskDetails({
    required String taskTitle,
    required String description,
    required TaskModel task,
  }) {
    setState(() {
      detailsScreen = TaskDetailsScreen(
        onBack: closeDetailsScreen,
        taskTitle: taskTitle,
        description: description,
        task: task,
        onDelete: () {
          debugPrint('Delete Task');
        },
        onEdit: () {
          debugPrint('Edit Task');
        },
      );
    });
  }

  // Close Details Screen
  void closeDetailsScreen() {
    setState(() {
      detailsScreen = null;
    });
    Get.find<AllTaskController>().fetchTasks();
  }

  // Go to Home
  void goToHome() {
    setState(() {
      currentIndex = 0;
      detailsScreen = null;
    });
  }

  // Open Profile Screen
  void openProfileScreen() {
    setState(() {
      detailsScreen = ProfileInfoScreen(
        onBack: closeDetailsScreen,
        onEditProfileTap: openEditProfile,
      );
    });
  }

  // Open Account Setting
  void openAccountSettingFromProfileBar() {
    setState(() {
      previousScreen = 'profileBar';

      detailsScreen = AccountSettingScreen(
        onBack: closeAccountSettingScreen,
        onAccountSettingTap: () {},
        onChangePasswordTap: openChangePasswordScreen,
      );
    });
  }

  // Open Help And Support
  void openHelpAndSupportScreen() {
    setState(() {
      previousScreen = 'profileBar';

      detailsScreen = HelpAndSupportScreen(
        onBack: () {
          setState(() {
            detailsScreen = null;
          });
        },
      );
    });
  }

  // Close Change Password
  void closeChangePasswordScreen() {
    setState(() {
      detailsScreen = AccountSettingScreen(
        onBack: closeAccountSettingScreen,
        onAccountSettingTap: () {},
        onChangePasswordTap: openChangePasswordScreen,
      );
    });
  }

  // Open Edit Profile
  void openEditProfile() {
    setState(() {
      detailsScreen = EditProfileScreen(
        onBack: () {
          setState(() {
            detailsScreen = null;
          });
        },
      );
    });
  }

  // Open Change Password
  void openChangePasswordScreen() {
    setState(() {
      detailsScreen = ChangePasswordScreen(
        onBack: closeChangePasswordScreen,
      );
    });
  }

  // Close Account Setting
  void closeAccountSettingScreen() {
    setState(() {
      if (previousScreen == 'profileScreen') {
        detailsScreen = ProfileInfoScreen(
          onBack: closeDetailsScreen,
          onEditProfileTap: openEditProfile,
        );
      } else {
        detailsScreen = null;
      }
    });
  }

  // Main Screens
  late final List<Widget> screens = [
    HomeScreen(
      onTaskTap: openTaskDetails,
    ),

    AddTaskScreen(
      onBack: goToHome,
    ),

    ProfileBar(
      onBack: goToHome,
      onProfileTap: openProfileScreen,
      onAccountSettingTap: openAccountSettingFromProfileBar,
      onHelpAndSupportTap: openHelpAndSupportScreen,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: detailsScreen ??
          IndexedStack(
            index: currentIndex,
            children: screens,
          ),

      bottomNavigationBar: CustomBottomNavbar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
            detailsScreen = null;
          });
        },
      ),
    );
  }
}
