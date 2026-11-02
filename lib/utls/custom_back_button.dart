import 'package:flutter/material.dart';

import '../constant/colors.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      width: 40,
      child: IconButton(
        onPressed: () {},
        icon: Icon(Icons.arrow_back_ios, color: AppColors.primaryColor),
        style: IconButton.styleFrom(
          backgroundColor: Color(0xFFF5FAF0),
          side: BorderSide(color: AppColors.primaryColor, width: 1),
          shape: CircleBorder(),
          fixedSize: Size(30, 30),
          padding: EdgeInsets.zero,
          elevation: 3,
          shadowColor: Colors.black.withOpacity(0.15),
        ),
      ),
    );
  }
}