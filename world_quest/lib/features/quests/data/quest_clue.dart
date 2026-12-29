import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:world_quest/core/theme/app_theme.dart';

import '../../../../../core/theme/app_colors.dart';

// TIMER CARD

class QuestTimerCard extends StatefulWidget {
  final int totalSeconds;
  final int initialRemainingSeconds;

  const QuestTimerCard({
    super.key,
    required this.totalSeconds,
    required this.initialRemainingSeconds,
  });

  @override
  State<QuestTimerCard> createState() => _QuestTimerCardState();
}

class _QuestTimerCardState extends State<QuestTimerCard> {
  late int remainingSeconds;
  Timer? timer;

  @override
  void initState() {
    super.initState();

    remainingSeconds = widget.initialRemainingSeconds;

    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (remainingSeconds > 0) {
        setState(() {
          remainingSeconds--;
        });
      } else {
        timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  String get formattedTime {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final progress = widget.totalSeconds <= 0
        ? 0.0
        : (remainingSeconds / widget.totalSeconds).clamp(0.0, 1.0);

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.space24),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.hourglass_bottom_rounded, size: 17),
                const SizedBox(width: 8),
                Text(
                  'TIME TO EXPLORE',
                  style: GoogleFonts.lato(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppTheme.space12),

            Text(
              formattedTime,
              style: GoogleFonts.lato(
                fontSize: 46,
                fontWeight: FontWeight.w800,
                letterSpacing: 2,

                height: 1.1,
              ),
            ),

            const SizedBox(height: AppTheme.space16),

            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: LinearProgressIndicator(value: progress, minHeight: 7),
            ),

            const SizedBox(height: AppTheme.space12),

            Text(
              remainingSeconds == 0
                  ? 'Time is up!'
                  : 'of ${widget.totalSeconds ~/ 60}:00 · '
                        'Take a breath. You’ve got this.',
              style: GoogleFonts.lato(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

// PROGRESS CHECKLIST

class QuestProgressChecklist extends StatelessWidget {
  const QuestProgressChecklist({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _progressStep(
          context: context,
          icon: Icons.location_on_rounded,
          title: 'Library courtyard',
          subtitle: 'Location verified',
          completed: true,
        ),

        _progressStep(
          context: context,
          icon: Icons.flag_rounded,
          title: 'Find the quest sign',
          completed: true,
        ),

        _progressStep(
          context: context,
          icon: Icons.qr_code_scanner_rounded,
          title: 'Scan the courtyard QR',
          completed: true,
        ),

        _progressStep(
          context: context,
          icon: Icons.lightbulb_outline_rounded,
          title: 'Solve the little riddle',
          subtitle: 'Current challenge',
          completed: false,
          isLast: true,
        ),
      ],
    );
  }

  Widget _progressStep({
    required BuildContext context,
    required IconData icon,
    required String title,
    String? subtitle,
    required bool completed,
    bool isLast = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: completed
                  ? Theme.of(context).colorScheme.secondary
                  : Theme.of(context).colorScheme.surfaceContainerHighest,
              border: Border.all(
                color: Theme.of(context).colorScheme.primary
                    .withValues(alpha: 0.2),
              ),
            ),
            child: Icon(
              completed ? Icons.check : icon,
              size: 17,
              color: completed
                  ? Theme.of(context).colorScheme.surface
                  : Theme.of(context).colorScheme.onSurface,
            ),
          ),

          const SizedBox(width: AppTheme.space12),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.lato(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),

                  if (subtitle != null) ...[
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: GoogleFonts.lato(
                        fontSize: 11,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),

          if (completed)
            Padding(
              padding: EdgeInsets.only(top: 5),
              child: Icon(Icons.verified_rounded, size: 16),
            )
          else
            Padding(
              padding: EdgeInsets.only(top: 5),
              child: Icon(Icons.radio_button_unchecked, size: 16),
            ),
        ],
      ),
    );
  }
}

// INTERACTIVE CLUE CARD

class QuestClueCard extends StatefulWidget {
  final String clueLabel;
  final String riddle;
  final String question;
  final List<String> options;
  final String hint;
  final ValueChanged<int>? onSubmit;

  const QuestClueCard({
    super.key,
    required this.clueLabel,
    required this.riddle,
    required this.question,
    required this.options,
    required this.hint,
    this.onSubmit,
  });

  @override
  State<QuestClueCard> createState() => _QuestClueCardState();
}

class _QuestClueCardState extends State<QuestClueCard> {
  int? selectedIndex;
  bool showHint = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shadowColor: Theme.of(context).colorScheme.surfaceContainerHighest,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
        side: BorderSide(width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.space24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Label
            Row(
              children: [
                Icon(Icons.auto_awesome, size: 16),
                const SizedBox(width: 8),
                Text(
                  widget.clueLabel,
                  style: GoogleFonts.lato(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.3,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Riddle
            Text(
              widget.riddle,
              style: GoogleFonts.cormorantGaramond(
                fontSize: 25,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onSurface,
                height: 1.3,
              ),
            ),

            const SizedBox(height: AppTheme.space12),

            Text(
              widget.question,
              style: GoogleFonts.lato(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),

            const SizedBox(height: 20),

            // Answer options
            ...List.generate(widget.options.length, (index) {
              final isSelected = selectedIndex == index;

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(30),
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 15,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Theme.of(context).colorScheme.secondary
                            : Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: isSelected
                              ? Theme.of(context).colorScheme.secondary
                              : Theme.of(context).colorScheme.onSurface
                                    .withValues(alpha: 0.5),
                          width: 1.3,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isSelected
                                ? Icons.check_circle_rounded
                                : Icons.circle_outlined,
                            color: isSelected
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.primary
                                      .withValues(alpha: 0.5),
                            size: 19,
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: Text(
                              widget.options[index],
                              style: GoogleFonts.lato(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: isSelected
                                    ? Theme.of(context).colorScheme.primary
                                    : Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),

            const SizedBox(height: AppTheme.space12),

            // Hint toggle
            InkWell(
              onTap: () {
                setState(() {
                  showHint = !showHint;
                });
              },
              child: Row(
                children: [
                  Icon(
                    Icons.lightbulb_outline_rounded,
                    size: 17,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    showHint ? 'Hide hint' : 'Need a little hint?',
                    style: GoogleFonts.lato(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    showHint
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ],
              ),
            ),

            AnimatedCrossFade(
              duration: const Duration(milliseconds: 250),
              crossFadeState: showHint
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              firstChild: const SizedBox(width: double.infinity),
              secondChild: Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface
                      .withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  widget.hint,
                  style: GoogleFonts.lato(
                    fontSize: 13,
                    color: Theme.of(context).colorScheme.onSurface,
                    height: 1.5,
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppTheme.space24),

            // Submit button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: selectedIndex == null
                    ? null
                    : () => widget.onSubmit?.call(selectedIndex!),
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  disabledBackgroundColor: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: 0.4),
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  'SUBMIT ANSWER',
                  style: GoogleFonts.lato(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.3,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
