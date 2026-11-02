import 'package:flutter/material.dart';
import '../constant/colors.dart';

class CustomBackButton extends StatelessWidget {
  final VoidCallback onBack;

  const CustomBackButton({
    super.key,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onBack,
      icon: Icon(
        Icons.arrow_back_ios,
        color: AppColors.primaryColor,
        size: 14,
      ),
      style: IconButton.styleFrom(
        backgroundColor: const Color(0xFFF5FAF0),
        side: BorderSide(
          color: AppColors.primaryColor,
          width: 0.1,
        ),
        shape: const CircleBorder(),
        fixedSize: const Size(30, 30),
        padding: EdgeInsets.zero,
        elevation: 3,
        shadowColor: Colors.black.withOpacity(0.15),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}