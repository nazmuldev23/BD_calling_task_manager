
import 'package:flutter/material.dart';
import 'package:task_manager/constant/images.dart';
import 'package:task_manager/data/models/task_model.dart';

import '../../../constant/text.dart';

class CustomTaskCard extends StatelessWidget {
  final String title;
  final String content;
  final TaskStatus status;
  final VoidCallback onTap;

  const CustomTaskCard({
    super.key,
    required this.title,
    required this.content,
    required this.status,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 155),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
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
            children: [
              // Icon and Status
              Row(
                children: [
                  Image.asset(
                    AppImages.taskCardIcon,
                    height: 26,
                    width: 26,
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: status.color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      status.label,
                      style: TextStyle(
                        color: status.color,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Title
              MediumText(
                text: title,
                fontWeight: FontWeight.w600,
                fontSize: 14,
                letterSpacing: 0,
              ),

              const SizedBox(height: 5),

              // Description
              Text(
                content.trim().isNotEmpty
                    ? content
                    : 'No description available',
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.4,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
