import 'package:flutter/material.dart';
import 'package:task_manager/view/home/widget/task_card.dart';

import '../../../constant/text.dart';
import '../widget/profile_avatar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String name = '/home-screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 10,
          children: [
            ProfileAvatar(),
            Column(
              spacing: 2.5,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MediumText(text: 'Hello Mojahid', fontWeight: FontWeight.w600,fontSize: 14,letterSpacing: 0,),
                SmallText(
                  text: 'Welcome to Task Manager',
                  fontSize: 12,
                  color: Color(0xFF000000),
                ),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MediumText(text: 'My Tasks', fontWeight: FontWeight.w500, fontSize: 18,letterSpacing: -0.2,),
              CustomTaskCard(title: 'Design Landing Page Header', description: 'Create a clean, responsive header section with logo, navigation links, and a clear call-to-action button.',),

            ],
          ),
        ),
      ),
    );
  }
}
