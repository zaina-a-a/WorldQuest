import 'package:flutter/material.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:world_quest/features/profile/widgets/profile_background.dart';
import 'package:world_quest/features/quests/widgets/quest_card.dart';
import 'package:world_quest/features/quests/widgets/quest_progress.dart';

import '../../../core/widgets/gradient_background.dart';

class QuestScreen extends StatelessWidget {
  const QuestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const QuestProfile(),
    );
  }
}

class QuestProfile extends StatefulWidget {
  const QuestProfile({super.key});

  @override
  State<QuestProfile> createState() => _QuestProfileState();
}

class _QuestProfileState extends State<QuestProfile> {
  bool _isStarted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Stack(
            children: [
              const ProfileBackground(),
              SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Container(
                      alignment: Alignment.topLeft,
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      child: _isStarted
                          ? QuestProgress(
                              onBack: () {
                                setState(() {
                                  _isStarted = false;
                                });
                              },
                            )
                          : const QuestCard(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        color: const Color.fromARGB(90, 255, 246, 230),
        padding: AppTheme.cardPadding,
        child: ElevatedButton(
          onPressed: () {
            setState(() {
              _isStarted = !_isStarted;
            });
          },
          child: Text(_isStarted ? 'Submit answer' : 'Start Quest'),
        ),
      ),
    );
  }
}
