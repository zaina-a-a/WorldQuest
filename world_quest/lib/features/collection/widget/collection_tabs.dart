import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';

class CollectionTabs extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const CollectionTabs({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
  });

  static const List<String> _labels = ['Cards', 'Titles', 'Achievements'];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppTheme.space8,
      children: [
        for (int i = 0; i < _labels.length; i++) _tab(i),
      ],
    );
  }

  Widget _tab(int index) {
    final bool selected = index == selectedIndex;

    return ChoiceChip(
      label: Text(_labels[index]),
      selected: selected,
      onSelected: (_) => onChanged(index),
      showCheckmark: false,
      selectedColor: AppColors.mulberry,
      backgroundColor: AppColors.ivory,
      shape: const StadiumBorder(),
      side: const BorderSide(color: AppColors.rosewater),
      labelStyle: GoogleFonts.lato(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: selected ? AppColors.ivory : AppColors.deepPlum,
      ),
    );
  }
}
