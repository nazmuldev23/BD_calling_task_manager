import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../auth_screens/login_screen.dart';

class SkipButton extends StatelessWidget {
  const SkipButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        Get.to(()=>LoginScreen());//getX navigation
      },
      child: Text(
        'Skip',
        style: TextStyle(color: Color(0xFF84C000), fontSize: 16),
      ),
    );
  }
}