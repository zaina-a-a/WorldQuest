import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/features/profile/widgets/Menu/widgets/on_display.dart';

import '../../../../../core/theme/app_theme.dart';
import '../Menu/widgets/Stats.dart';
import '../../../../../core/theme/app_colors.dart';

class Menu extends StatelessWidget {
  const Menu({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.surface,

      child: Padding(
        padding: AppTheme.cardPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. 3 Stats Row
            Stats(),
            // 2. "My little showcase" Header + 3 Cards
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("My little showcase"),
                TextButton(onPressed: () {}, child: const Text('Edit ›')),
              ],
            ),

            IntrinsicHeight(child: OnDisplay()),
            SizedBox(height: 10),

            // 3. "Every trail tells a story" Card
            Container(
              padding: EdgeInsets.all(20),
              margin: EdgeInsets.only(top: 10, bottom: 10),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                border: Border.all(
                  color: Theme.of(context).colorScheme.outline,
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).colorScheme.primary
                        .withValues(alpha: 0.24),
                    blurRadius: 2,
                    offset: const Offset(2, 2),
                  ),
                ],
              ),
              //margin: EdgeInsets.all(20),
              child: Row(
                spacing: 5,
                children: [
                  Icon(Icons.star_border, size: 30),
                  Text(
                    "Every trail tells a story",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.aBeeZee(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
            // Quest(),
            // 4. Clickable Menu Items
            ListTile(
              leading: Icon(Icons.brush_outlined),
              title: Text("Edit pofile"),
              trailing: Icon(Icons.arrow_forward_ios_rounded),
              // isThreeLine: true,
            ),
            ListTile(
              leading: Icon(Icons.access_time),
              title: Text("Quest history"),
              trailing: Icon(Icons.arrow_forward_ios_rounded),
              // isThreeLine: true,
            ),
            ListTile(
              leading: Icon(Icons.settings_outlined),
              title: Text("Settings & privacy"),

              trailing: Icon(Icons.arrow_forward_ios_rounded),
              // isThreeLine: true,
            ),

            // 5. Privacy Footer Note
            Text(
              'Your profile never shares your live location.',
              textAlign: TextAlign.center,
              style: GoogleFonts.lato(
                fontSize: 9.5,
                color: Theme.of(context).colorScheme.onTertiaryFixedVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
