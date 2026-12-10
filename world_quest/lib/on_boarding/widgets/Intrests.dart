import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:world_quest/core/data/user_data.dart';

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

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppTheme.space8,
      runSpacing: AppTheme.space8,
      children: interests.map((interest) {
        final isSelected = UserInfo.interests.contains(interest);

        return FilterChip(
          label: Text(
            interest,
            style: GoogleFonts.lato(fontWeight: FontWeight.w600),
          ),
          selected: isSelected,
          onSelected: (selected) {
            setState(() {
              if (selected) {
                UserInfo.interests.add(interest);
              } else {
                UserInfo.interests.remove(interest);
              }
            });
          },
          //backgroundColor: Theme.of(context).colorScheme.surface,
          //selectedColor: Theme.of(context).colorScheme.primary,
          //checkmarkColor: Theme.of(context).colorScheme.onPrimary,
          side: BorderSide(
            color: isSelected
                ? Theme.of(context).colorScheme.surfaceVariant
                : Theme.of(context).colorScheme.outline,
          ),
          labelStyle: TextStyle(
            color: isSelected
                ? Theme.of(context).colorScheme.onSurface
                : Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
          ),
        );
      }).toList(),
    );
  }
}
