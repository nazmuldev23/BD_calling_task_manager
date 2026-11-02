import 'package:flutter/material.dart';
import 'package:task_manager/constant/images.dart';
import 'package:task_manager/view/profile_screen/widgets/menu_card.dart';

import '../../constant/text.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String name = '/profile-screen';

  static const Color primaryColor = Color(0xFF84C000);
  static const Color backgroundColor = Color(0xFFF7F8F6);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header and Profile Image
            SizedBox(
              height: 195,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  // Green Header
                  ClipPath(
                    clipper: HeaderClipper(),
                    child: Image.asset(
                      AppImages.profileScreenBg,
                      height: 150,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  // Profile Image
                  Positioned(
                    top: 84,
                    child: Container(
                      height: 94,
                      width: 94,
                      padding: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const CircleAvatar(
                        backgroundImage: AssetImage(
                          'assets/images/profile.png',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Menu Section
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  spacing: 15,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MenuCard(
                        text: 'My ProFile',
                        onTap: (){},
                        icon: Icons.account_circle_outlined,
                        showArrow: true
                    ),
                    MenuCard(
                        text: 'Account Setting',
                        onTap: (){},
                        icon: Icons.settings_outlined,
                        showArrow: true
                    ),
                    MediumText(text: 'More',fontWeight: FontWeight.w500, fontSize: 16, letterSpacing: 0),
                    MenuCard(
                        text: 'Terms & Condition',
                        onTap: (){},
                        icon: Icons.article_outlined,
                        showArrow: true
                    ),
                    MenuCard(
                        text: 'Privacy policy',
                        onTap: (){},
                        icon: Icons.checklist,
                        showArrow: true
                    ),
                    MenuCard(
                        text: 'Help/Support',
                        onTap: (){},
                        icon: Icons.help_outline,
                        showArrow: true
                    ),
                    MenuCard(
                        text: 'Log Out',
                        onTap: (){},
                        icon: Icons.settings,
                        showArrow: false
                    ),

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class HeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.lineTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height * 0.62);

    path.quadraticBezierTo(
      size.width * 0.50,
      size.height * 1.20,
      0,
      size.height * 0.62,
    );

    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}