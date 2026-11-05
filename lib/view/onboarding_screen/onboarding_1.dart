import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:task_manager/constant/colors.dart';
import 'package:task_manager/constant/images.dart';
import 'package:task_manager/view/onboarding_screen/onboarding_2.dart';
import 'package:task_manager/view/onboarding_screen/widget/custom_page_indicator.dart';
import 'package:task_manager/view/onboarding_screen/widget/description.dart';
import 'package:task_manager/view/onboarding_screen/widget/heading.dart';
import 'package:task_manager/view/onboarding_screen/widget/onboarding_button.dart';
import 'package:task_manager/view/onboarding_screen/widget/skip_button.dart';

import '../../constant/strings.dart';

class Onboarding1 extends StatelessWidget {
  const Onboarding1({super.key});

  static const String name = '/onboarding-1';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //app bar
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [SkipButton()],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            children: [
              //onboarding image
              Image.asset(
                AppImages.onboarding1,
                height: 280,
                width: 280,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 50),
              //onboarding heading
              Heading(text: AppStrings.onboardingHeadingText1),
              SizedBox(height: 10),
              //onboarding description
              Description(title: AppStrings.onboardingDescriptionText1),
              SizedBox(height: 50),
              //indicator
              CustomPageIndicator(currentIndex: 0, itemCount: 3,),
              SizedBox(height: 250),
              //button
              OnboardingButton(text: "Next", onTap: () {
                Get.to(() => Onboarding2());//getX navigation
              }),
            ],
          ),
        ),
      ),
    );
  }
}
