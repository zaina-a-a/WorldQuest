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
      children: [for (int i = 0; i < _labels.length; i++) _tab(i, context)],
    );
  }

  Widget _tab(int index, BuildContext context) {
    final bool selected = index == selectedIndex;

    return ChoiceChip(
      label: Text(_labels[index]),
      selected: selected,
      onSelected: (_) => onChanged(index),
      showCheckmark: false,
      selectedColor: Theme.of(context).colorScheme.primary,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const StadiumBorder(),
      side: BorderSide(color: Theme.of(context).colorScheme.outline),
      labelStyle: GoogleFonts.lato(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: selected
            ? Theme.of(context).colorScheme.onPrimary
            : Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}
