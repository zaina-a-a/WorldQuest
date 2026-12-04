import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'YOUR NEXT CHAPTER',
                    style: GoogleFonts.lato(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AppColors.deepPlum,
                    ),
                  ),
                  Text(
                    'Hello, Zozey ✧',
                    style: GoogleFonts.caveat(
                      fontSize: 34,
                      fontWeight: FontWeight.w700,
                      color: AppColors.mulberry,
                    ),
                  ),
                ],
              ),
            ),
            CircleAvatar(
              radius: 28,
              backgroundColor: AppColors.ivory,
              child: ClipOval(
                child: Image.asset(
                  'assets/images/avatar_fox.png',
                  width: 52,
                  height: 52,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) =>
                      const Icon(Icons.person, color: AppColors.mulberry),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Text(
                'University of Jordan',
                style: GoogleFonts.lato(
                  fontSize: 13,
                  color: AppColors.mutedPlum,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.champagne,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.rosewater),
              ),
              child: Text(
                '120',
                style: GoogleFonts.lato(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.mulberry,
                ),
              ),
            ),
            const SizedBox(width: AppTheme.space8),
            Text(
              'pts',
              style: GoogleFonts.lato(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.mutedPlum,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
