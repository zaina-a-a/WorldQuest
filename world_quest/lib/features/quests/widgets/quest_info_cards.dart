import 'package:flutter/material.dart';
import 'package:world_quest/core/theme/app_colors.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestTime extends StatelessWidget {
  const QuestTime({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shadowColor: Theme.of(context).colorScheme.shadow,
      child: _timeCard(
        context: context,
        value: '8 min attempt',
        points: '+10 points',
        label: 'Complete your 3rd General quest to unlock Campus Scout.',
      ),
    );
  }

  Widget _timeCard({
    required BuildContext context,
    required String value,
    required String points,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space16),
      decoration: BoxDecoration(
        //color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                Icons.access_time,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              const SizedBox(width: AppTheme.space16),
              Text(
                value,
                style: GoogleFonts.lato(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const Spacer(),
              Text(
                points,
                style: GoogleFonts.lato(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
          SizedBox(height: AppTheme.space16),
          Text(
            label,
            style: GoogleFonts.lato(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class QuestLocation extends StatelessWidget {
  const QuestLocation({super.key});
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.surfaceBright,
      elevation: 4,
      shadowColor: Theme.of(context).colorScheme.shadow,
      child: _locationCard(
        context: context,
        location: 'Library courtyard',
        distance: '30 m away · You’re within the 80 m start area',
        details: 'Public outdoor area · Step-free access',
      ),
    );
  }

  Widget _locationCard({
    required BuildContext context,
    required String location,
    required String distance,
    required String details,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space16),
      decoration: BoxDecoration(
        //  color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              const SizedBox(width: AppTheme.space12),
              Text(
                location,
                style: GoogleFonts.lato(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.space12),
          Text(
            distance,
            style: GoogleFonts.lato(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: AppTheme.space16),
          Text(
            details,
            style: GoogleFonts.lato(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class QuestSteps extends StatelessWidget {
  const QuestSteps({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: _stepsList(
        context: context,
        value: '8 min attempt',
        points: '+10 points',
        label: 'Complete your 3rd General quest to unlock Campus Scout.',
      ),
    );
  }

  Widget _stepsList({
    required BuildContext context,
    required String value,
    required String points,
    required String label,
  }) {
    return Container(
      child: ListView(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          numberedStep(
            context,
            1,
            'Find the hidden statue in the library courtyard.',
          ),
          numberedStep(context, 2, 'Solve the riddle to unlock the next clue.'),
          numberedStep(
            context,
            3,
            'Take a photo of the landmark and upload it.',
          ),
        ],
      ),
    );
  }
}

Widget numberedStep(
  BuildContext context,
  int stepNumber,
  String stepDescription,
) {
  return ListTile(
    leading: CircleAvatar(
      backgroundColor: const Color.fromARGB(79, 240, 220, 227),
      child: Text(
        '$stepNumber',
        style: GoogleFonts.lato(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    ),
    title: Text(
      stepDescription,
      style: GoogleFonts.lato(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    ),
  );
}

class QuestChecking extends StatelessWidget {
  const QuestChecking({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shadowColor: Theme.of(context).colorScheme.shadow,
      child: _CheckingCard(
        context: context,
        title: "How it's verified",
        label: 'Location check + quest QR + one answer. No photos or personal information needed. One reward per quest.',
      ),
    );
  }

  Widget _CheckingCard({
    required BuildContext context,
    required String title,
    required String label,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTheme.space16),
      decoration: BoxDecoration(
        //color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.lato(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              //color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: AppTheme.space8),
          Text(
            label,
            style: GoogleFonts.lato(
              fontSize: 14,
              //color: Theme.of(context).colorScheme.onSurface,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class QuestTags extends StatelessWidget {
  final String category;
  final String difficulty;
  const QuestTags({
    super.key,
    required this.category,
    required this.difficulty,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Card(
          color: Theme.of(context).colorScheme.primaryContainer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
          ),
          child: _tagCard(label: category),
        ),
        const SizedBox(width: AppTheme.space8),
        Card(
          color: Theme.of(context).colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
          ),
          child: _tagCard(label: difficulty),
        ),
      ],
    );
  }

  Widget _tagCard({required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.space16,
        vertical: AppTheme.space8,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
      ),
      child: Text(
        label,
        style: GoogleFonts.lato(fontSize: 13, fontWeight: FontWeight.w700),
      ),
    );
  }
}
