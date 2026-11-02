
import 'package:flutter/material.dart';
import 'package:task_manager/constant/images.dart';

import '../../../constant/text.dart';

class CustomTaskCard extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onTap;

  const CustomTaskCard({
    super.key,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        height: 141,
        width: 358,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              spreadRadius: 0,
              offset: const Offset(0, 2),
            ),
          ],
          image: DecorationImage(
            image: AssetImage(AppImages.taskCardBG),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Icon
              Image.asset(
                AppImages.taskCardIcon,
                height: 26,
                width: 26,
              ),

              const SizedBox(height: 8),

              // Title
              MediumText(
                text: title,
                fontWeight: FontWeight.w500,
                fontSize: 14,
                letterSpacing: 0,
              ),

              const SizedBox(height: 4),

              // Description
              DescriptionText(
                text: description,
                fontSize: 12,
                letterSpacing: 0,
                textAlign: TextAlign.start,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
