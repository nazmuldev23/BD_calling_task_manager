
import 'package:flutter/material.dart';

import '../../../constant/images.dart';

class EditProfileAvatar extends StatelessWidget {
  final VoidCallback onCameraTap;

  const EditProfileAvatar({
    super.key,

    required this.onCameraTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 116,
        height: 116,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Profile Image
            Container(
              height: 112,
              width: 112,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFC5B5FF),
              ),
              child: ClipOval(
                child: Image.asset(
                  AppImages.profile,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Camera Icon
            Positioned(
              right: 6,
              bottom: 6,
              child: GestureDetector(
                onTap: onCameraTap,
                child: Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF84C000),
                      width: 0.8,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.10),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    size: 19,
                    color: Color(0xFF52634A),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
