import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:world_quest/core/data/user_data.dart';
import 'package:world_quest/core/providers/profile_provider.dart';
import 'package:world_quest/core/theme/theme_controller.dart';
import 'package:world_quest/core/theme/theme_picker.dart';
import 'package:world_quest/main.dart';
import 'package:world_quest/on_boarding/screens/set_up.dart';
import 'package:world_quest/on_boarding/screens/welcome.dart';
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
              leading: const Icon(Icons.brush_outlined),
              title: const Text('Edit profile'),

              trailing: const Icon(Icons.arrow_forward_ios_rounded),
              onTap: () {
                // Prefill the setup screen with the saved profile.
                final profile = context.read<ProfileProvider>();
                userName.text = profile.name;
                UserData.major = profile.major;
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SetUp()),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.access_time),
              title: const Text('Quest history'),
              trailing: const Icon(Icons.arrow_forward_ios_rounded),
              onTap: () => _comingSoon(context, 'Quest history'),
            ),
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text('Settings & privacy'),
              trailing: const Icon(Icons.arrow_forward_ios_rounded),
              onTap: () => showThemePicker(context, themeController),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _signOut(context),
                icon: const Icon(Icons.logout),
                label: const Text('Sign out'),
              ),
            ),
            const SizedBox(height: 12),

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

  void _comingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$feature is coming soon.')));
  }

  Future<void> _signOut(BuildContext context) async {
    try {
      await FirebaseAuth.instance.signOut();
      if (!context.mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const Welcome()),
        (route) => false,
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not sign out. Try again.')),
      );
    }
  }
}
