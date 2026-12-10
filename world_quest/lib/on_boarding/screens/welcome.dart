import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_palette.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:world_quest/core/widgets/gradient_background.dart';
import 'package:world_quest/features/map/map.dart';
import 'package:world_quest/on_boarding/screens/sign_in.dart';
import 'package:world_quest/on_boarding/screens/sign_up.dart'; // adjust to your file name

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              children: [
                // LOGO
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: AppTheme.space8,
                  children: [
                    Icon(
                      Icons.explore_outlined,
                      color: Theme.of(context).colorScheme.primary,
                      size: 22,
                    ),
                    Text(
                      'world quest',
                      style: AppTheme.handwrittenAccent(context.palette)
                          .copyWith(fontSize: 28),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'THE CAMPUS IS YOUR WORLD',
                  style: _style(context, 10, true),
                ),
                const SizedBox(height: 20),

                // ILLUSTRATION
                Card(
                  color: Theme.of(context).colorScheme.surface,
                  elevation: 4,
                  shadowColor: Theme.of(context).colorScheme.primary
                      .withValues(alpha: 0.15),
                  clipBehavior: Clip.antiAlias,
                  child: CampusMap(),
                ),
                const Spacer(),

                // HEADLINE
                Text(
                  'A little curiosity.\nA whole world to find.',
                  textAlign: TextAlign.center,
                  style: AppTheme.handwrittenAccent(context.palette)
                      .copyWith(fontSize: 34),
                ),
                const SizedBox(height: 16),
                Text(
                  'Follow clues, discover campus corners, and\ncollect stories along the way.',
                  textAlign: TextAlign.center,
                  style: _style(context, 14),
                ),
                const SizedBox(height: 14),
                Text(
                  '◆  UNIVERSITY OF JORDAN  ◆',
                  style: _style(context, 10, true),
                ),
                const Spacer(),

                // BUTTONS
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SignUp()),
                      );
                    },
                    child: const Text('Create account'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.surface,
                      foregroundColor: Theme.of(context).colorScheme.onSurface,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignIn()),
                      );
                    },
                    child: const Text('Sign in'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  TextStyle _style(BuildContext context, double size, [bool bold = false]) {
    return GoogleFonts.lato(
      fontSize: size,
      fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
      color: Theme.of(context).colorScheme.onSurface,
    );
  }
}
