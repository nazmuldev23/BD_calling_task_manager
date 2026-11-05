import 'package:flutter/material.dart';
import '../../../constant/colors.dart';

class CustomPageIndicator extends StatelessWidget {
  final int currentIndex;
  final int itemCount;

  const CustomPageIndicator({
    super.key,
    required this.currentIndex,
    this.itemCount = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(itemCount, (index) {
        final bool isActive = index == currentIndex;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 6,
          width: isActive ? 28 : 6,
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.primaryColor
                : AppColors.indicatorColor,
            borderRadius: BorderRadius.circular(10),
          ),
        );
      }),
    );
  }
}