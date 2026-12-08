import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:world_quest/features/quests/screens/quest_screen.dart';

class FeaturedQuestCard extends StatelessWidget {
  const FeaturedQuestCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.ivory,
      elevation: 4,
      shadowColor: AppColors.deepPlum.withValues(alpha: 0.15),
      clipBehavior: Clip.antiAlias,
      child: _featuredCard(),
    );
  }

  Widget _featuredCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(
          'assets/images/campus_illustration.png',
          height: 135,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(
            height: 135,
            color: AppColors.rosewater,
            alignment: Alignment.center,
            child: const Icon(Icons.account_balance, color: AppColors.mulberry),
          ),
        ),
        Padding(
          padding: AppTheme.cardPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 7,
            children: [
              Text('RECOMMENDED FOR YOU · GENERAL', style: _style(10, true)),
              Text(
                'Campus Compass',
                style: GoogleFonts.cormorantGaramond(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic,
                  color: AppColors.mulberry,
                ),
              ),
              Text('A small clue. A new corner of campus.', style: _style(13)),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Easy  ·  8 min  ·  Library · 30 m',
                      style: _style(12),
                    ),
                  ),
                  Text('+10 pts', style: _style(13, true)),
                ],
              ),

              Builder(
                builder: (context) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const QuestScreen()),
                  ),
                  leading: const Icon(
                    Icons.location_on,
                    color: AppColors.mulberry,
                  ),
                  title: Text('Discover this quest', style: _style(14, true)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  TextStyle _style(double size, [bool bold = false]) {
    return GoogleFonts.lato(
      fontSize: size,
      fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
      color: AppColors.deepPlum,
    );
  }
}
