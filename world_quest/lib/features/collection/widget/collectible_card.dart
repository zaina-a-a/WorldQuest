import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_theme.dart';

class CollectibleCard extends StatelessWidget {
  final String folder; // must match the folder name exactly
  final String theme; // Botanical, Celestial, Rose or Sky
  final String status;
  final bool owned;
  final bool selected;
  final VoidCallback? onTap;

  const CollectibleCard({
    super.key,
    required this.folder,
    required this.theme,
    required this.status,
    this.owned = false,
    this.selected = false,
    this.onTap,
  });

  String get _asset {
    final state = selected ? 'Selected' : 'Default';
    return 'assets/images/Cards/$folder/Theme=$theme, State=$state.png';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: owned ? onTap : null,
      child: Column(
        children: [
          Expanded(
            child: Opacity(
              opacity: owned ? 1 : 0.4,
              child: Image.asset(
                _asset,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  debugPrint('ASSET ERROR: $error');
                  return const Center(
                    child: Icon(Icons.image_not_supported_outlined),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: AppTheme.space8),
          Text(
            status,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.lato(
              fontSize: 10,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
