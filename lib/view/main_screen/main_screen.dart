
import 'package:flutter/material.dart';

import 'package:task_manager/view/profile_screen/profile_screen.dart';
import 'package:task_manager/view/profile_screen/profile_info_screen.dart';

import '../add_task/add_task_screen.dart';
import '../bottom_nav_bar/custom_bottom_nav_bar.dart';
import '../home/screens/home_screen.dart';
import '../home/screens/task_details_screen.dart';
import '../profile_screen/account_setting_screen.dart';
import '../profile_screen/change_password_screen.dart';
import '../profile_screen/edit_profile_screen.dart';
import '../profile_screen/help_and_support_screen.dart';
// import '../profile_screen/privacy_policy_screen.dart';
// import '../profile_screen/terms_and_condition_screen.dart';

class MainScreen extends StatefulWidget {
  static const String name = '/main-screen';

  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  Widget? detailsScreen;

  // Previous Screen Tracking
  String previousScreen = '';

  // Open Task Details
  void openTaskDetails({
    required String taskTitle,
    required String description,
  }) {
    setState(() {
      detailsScreen = TaskDetailsScreen(
        onBack: closeDetailsScreen,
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

  // Close Details Screen
  void closeDetailsScreen() {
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
      detailsScreen = ProfileInfoScreen(
        onBack: closeDetailsScreen,
        onEditProfileTap: openEditProfile,
      );
    });
  }

  // Open Account Setting From ProfileBar
  void openAccountSettingFromProfileBar() {
    setState(() {
      previousScreen = 'profileBar';

      detailsScreen = AccountSettingScreen(
        onBack: closeAccountSettingScreen,
        onAccountSettingTap: () {  },
        onChangePasswordTap: openChangePasswordScreen,
      );
    });
  }
// Open Terms & Condition Screen
//   void openTermsAndConditionScreen() {
//     setState(() {
//       previousScreen = 'profileBar';
//
//       detailsScreen = TermsAndConditionScreen(
//         onBack: () {
//           setState(() {
//             detailsScreen = null;
//           });
//         },
//       );
//     });
//   }
  // Open Privacy Policy Screen
  // void openPrivacyPolicyScreen() {
  //   setState(() {
  //     previousScreen = 'profileBar';
  //
  //     detailsScreen = PrivacyPolicyScreen(
  //       onBack: () {
  //         setState(() {
  //           detailsScreen = null;
  //         });
  //       },
  //     );
  //   });
  // }
  // Open Terms & Condition Screen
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
  //Open change password screen
  void closeChangePasswordScreen() {
  setState(() {
    detailsScreen = AccountSettingScreen(
      onBack: closeAccountSettingScreen,
      onAccountSettingTap: () {},
      onChangePasswordTap: openChangePasswordScreen,
    );
  });
}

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

  // Back To Previous Screen
  void openChangePasswordScreen() {
  setState(() {
    detailsScreen = ChangePasswordScreen(
      onBack: closeChangePasswordScreen,
    );
  });
}



  // Back To Previous Screen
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
      // onTermsTap: openTermsAndConditionScreen,
      // onPrivacyPolicyTap: openPrivacyPolicyScreen,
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
