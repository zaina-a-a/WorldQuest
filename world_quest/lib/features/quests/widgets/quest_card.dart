import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/features/home/screens/home_screen.dart';

import 'quest_info_cards.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/theme/app_colors.dart';

class QuestCard extends StatelessWidget {
  const QuestCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      //color: Theme.of(context).colorScheme.surface,
      child: Padding(
        padding: AppTheme.cardPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Row(
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    size: 18,
                    //color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(width: AppTheme.space8),
                Text(
                  "THE ADVENTURE",
                  style: GoogleFonts.lato(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                    // color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.space16),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
              child: Image.asset(
                'assets/images/QuestPic.png',
                width: double.infinity,
                height: 240,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  debugPrint('ASSET ERROR: $error');
                  return Container(
                    width: double.infinity,
                    height: 240,
                    //color: Theme.of(context).colorScheme.surface,
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      size: 48,
                      //color: Theme.of(context).colorScheme.onSurface,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 15),
            const QuestTags(category: 'General', difficulty: 'Easy'),
            Text(
              "Campus Compass",
              style: GoogleFonts.cormorantGaramond(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                //color: Theme.of(context).colorScheme.primary,
              ),
            ),
            Text(
              "Every great adventure starts with a small clue. Find the library courtyard and let curiosity lead the way.",
              style: GoogleFonts.lato(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                //color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 15),
            const QuestTime(),
            const SizedBox(height: 15),
            const QuestLocation(),
            const SizedBox(height: 15),
            const QuestSteps(),
            const SizedBox(height: 15),
            const QuestChecking(),
            Text(
              'Your profile never shares your live location.',
              textAlign: TextAlign.center,
              style: GoogleFonts.lato(
                fontSize: 9.5,
                //  color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
