
import 'package:flutter/material.dart';
import 'package:task_manager/view/profile_screen/profile_screen.dart';
import 'package:task_manager/view/profile_screen/profile_info_screen.dart';

import '../add_task/add_task_screen.dart';
import '../bottom_nav_bar/custom_bottom_nav_bar.dart';
import '../home/screens/home_screen.dart';
import '../home/screens/task_details_screen.dart';

class MainScreen extends StatefulWidget {
  static const String name = '/main-screen';

  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  Widget? detailsScreen;

  // Open Task Details
  void openTaskDetails({
    required String taskTitle,
    required String description,
  }) {
    setState(() {
      detailsScreen = TaskDetailsScreen(
        onBack: closeTaskDetails,
        taskTitle: taskTitle,
        description: description,
        onDelete: () {
          debugPrint('Delete Task');
        },
        onEdit: () {
          debugPrint('Edit Task');
        },
      );
    });
  }

  // Close Task Details
  void closeTaskDetails() {
    setState(() {
      detailsScreen = null;
    });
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
      detailsScreen = ProfileScreen(
        onBack: closeProfileScreen,
      );
    });
  }

  // Back to ProfileBar
  void closeProfileScreen() {
    setState(() {
      detailsScreen = null;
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
      onMenuTap: openProfileScreen,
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

      // Bottom Navigation Bar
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
