import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:world_quest/features/quests/widgets/quest_clue.dart';

class QuestProgress extends StatelessWidget {
  final VoidCallback? onBack;
  final VoidCallback? onSubmitAnswer;

  const QuestProgress({super.key, this.onBack, this.onSubmitAnswer});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: AppTheme.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 6),

            // Header
            Row(
              children: [
                IconButton(
                  onPressed: onBack,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    size: 18,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(width: AppTheme.space12),
                Text(
                  'QUEST IN PROGRESS',
                  style: GoogleFonts.lato(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.5,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const Spacer(),
                Icon(
                  Icons.explore_outlined,
                  color: Theme.of(context).colorScheme.onSurface,
                  size: 22,
                ),
              ],
            ),

            const SizedBox(height: AppTheme.space24),

            // Quest title
            Text(
              'Your adventure awaits.',
              style: GoogleFonts.lato(
                fontSize: 13,
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              'Campus Compass',
              style: GoogleFonts.cormorantGaramond(
                fontSize: 36,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),

            const SizedBox(height: 20),

            // Timer
            const QuestTimerCard(
              totalSeconds: 480,
              initialRemainingSeconds: 402,
            ),

            const SizedBox(height: AppTheme.space24),

            // Progress section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'YOUR PROGRESS',
                  style: GoogleFonts.lato(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                Text(
                  '3 OF 4 COMPLETED',
                  style: GoogleFonts.lato(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppTheme.space12),

            const QuestProgressChecklist(),

            const SizedBox(height: AppTheme.space24),

            // Clue card
            QuestClueCard(
              clueLabel: 'CLUE 01  /  01',
              riddle: '“I hold a thousand journeys, but I never take a step.”',
              question: 'What am I?',
              options: ['A book', 'A compass', 'A tree'],
              hint: 'Look along the shelves inside the main library.',
              onSubmit: onSubmitAnswer,
            ),

            const SizedBox(height: AppTheme.space16),

            // Footer
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.verified_rounded,
                    size: 15,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      'QR verified · Ready for your next challenge',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.lato(
                        fontSize: 11,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppTheme.space24),
          ],
        ),
      ),
    );
  }
}
