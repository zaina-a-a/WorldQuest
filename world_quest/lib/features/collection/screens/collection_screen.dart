import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:world_quest/core/widgets/button_nav_bar.dart';
import 'package:world_quest/core/widgets/gradient_background.dart';
import 'package:world_quest/features/collection/widget/achievements_view.dart';
import 'package:world_quest/features/collection/widget/cards_view.dart';
import 'package:world_quest/features/collection/widget/collection_tabs.dart';
import 'package:world_quest/features/collection/widget/titles_view.dart';

class CollectionScreen extends StatefulWidget {
  const CollectionScreen({super.key});

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  int _selectedTab = 0;

  static const List<String> _headlines = [
    'Little treasures,\nbig stories.',
    'A name for every chapter.',
    'Every step adds up.',
  ];

  static const List<Widget> _views = [
    CardsView(),
    TitlesView(),
    AchievementsView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            // A new key per tab makes each tab start at the top.
            key: ValueKey(_selectedTab),
            padding: AppTheme.cardPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _header(),
                if (_selectedTab == 0) ...[
                  const SizedBox(height: AppTheme.space8),
                  Text(
                    'Your campus adventures, collected.',
                    style: GoogleFonts.lato(
                      fontSize: 13,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
                const SizedBox(height: AppTheme.space16),
                CollectionTabs(
                  selectedIndex: _selectedTab,
                  onChanged: (index) => setState(() => _selectedTab = index),
                ),
                const SizedBox(height: AppTheme.space16),
                _views[_selectedTab],
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const ButtonNavBar(currentIndex: 2),
    );
  }

  Widget _header() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            _headlines[_selectedTab],
            style: GoogleFonts.cormorantGaramond(
              fontSize: 28,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
              height: 1.1,
            ),
          ),
        ),
        if (_selectedTab == 0)
          Icon(
            Icons.copy_outlined,
            color: Theme.of(context).colorScheme.primary,
          ),
      ],
    );
  }
}
