import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:world_quest/features/collection/screens/collection_screen.dart';
import 'package:world_quest/features/map/screens/map_screen.dart';
import 'package:world_quest/features/profile/screens/profile_screen.dart';
import 'package:world_quest/features/home/screens/home_screen.dart';

class ButtonNavBar extends StatelessWidget {
  /// 0 = Home, 1 = Explore, 2 = Collection, 3 = Profile
  final int currentIndex;

  const ButtonNavBar({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surface,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppTheme.space8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _item(context, 0, Icons.home_outlined, 'Home'),
              _item(context, 1, Icons.map_outlined, 'Explore'),
              _item(
                context,
                2,
                Icons.collections_bookmark_outlined,
                'Collection',
              ),
              _item(context, 3, Icons.person_2_outlined, 'Profile'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _item(BuildContext context, int index, IconData icon, String label) {
    final bool selected = index == currentIndex;

    return InkWell(
      onTap: () => _open(context, index),
      borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.space16,
              vertical: AppTheme.space8,
            ),
            decoration: BoxDecoration(
              color: selected
                  ? Theme.of(context).colorScheme.primaryContainer
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
            ),
            child: Icon(
              icon,
              size: 26,
              //color: Theme.of(context).colorScheme.onTertiaryFixedVariant
              //  .withOpacity(selected ? 1 : 0.4),
            ),
          ),
          Text(
            label,
            style: GoogleFonts.lato(
              fontSize: 11,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  void _open(BuildContext context, int index) {
    if (index == currentIndex) return;

    final Widget screen;

    switch (index) {
      case 0:
        screen = const HomeScreen();
      case 1:
        screen = const MapScreen();
      case 2:
        screen = const CollectionScreen();
      case 3:
        screen = const MainProfile();
      default:
        return;
    }
    // Replace the current tab so screens don't pile up.
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, _, _) => screen,
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
  }
}
