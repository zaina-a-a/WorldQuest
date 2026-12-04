import 'package:flutter/material.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:world_quest/features/profile/widgets/profile_background.dart';

import '../../../core/widgets/button_nav_bar.dart';
import '../../../core/widgets/gradient_background.dart';
import '../widgets/Menu/menu.dart';
import '../widgets/profile_header.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainProfile(),
    );
  }
}

class MainProfile extends StatelessWidget {
  const MainProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      home: Scaffold(
        body: GradientBackground(
          child: SafeArea(
            child: Stack(
              children: [
                ProfileBackground(),
                SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      const ProfileHeader(),
                      Container(
                        alignment: Alignment.topLeft,
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        child: Menu(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: ButtonNavBar(currentIndex: 3),
      ),
    );
  }
}
