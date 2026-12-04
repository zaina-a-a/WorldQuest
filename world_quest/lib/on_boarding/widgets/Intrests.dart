import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';

class Interests extends StatefulWidget {
  const Interests({super.key});

  @override
  State<Interests> createState() => _InterestsState();
}

class _InterestsState extends State<Interests> {
  final List<String> interests = [
    'Art 🎨',
    'Science 🔬',
    'History 🏛️',
    'Travel ✈️',
    'Nature 🌿',
    'Technology 💻',
    'Gaming 🎮',
    'Music 🎵',
    'Photography 📸',
    'Space 🚀',
    'Literature 📚',
    'Adventure 🧭',
  ];

  final Set<String> selectedInterests = {};

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppTheme.space8,
      runSpacing: AppTheme.space8,
      children: interests.map((interest) {
        final isSelected = selectedInterests.contains(interest);

        return FilterChip(
          label: Text(
            interest,
            style: GoogleFonts.lato(fontWeight: FontWeight.w600),
          ),
          selected: isSelected,
          onSelected: (selected) {
            setState(() {
              if (selected) {
                selectedInterests.add(interest);
              } else {
                selectedInterests.remove(interest);
              }
            });
          },
          backgroundColor: AppColors.ivory,
          selectedColor: AppColors.mulberry,
          checkmarkColor: AppColors.rosewater,
          side: BorderSide(
            color: isSelected ? AppColors.mulberry : AppColors.rosewater,
          ),
          labelStyle: TextStyle(
            color: isSelected ? AppColors.ivory : AppColors.mulberry,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
          ),
        );
      }).toList(),
    );
  }
}
