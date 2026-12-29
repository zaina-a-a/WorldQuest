import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:world_quest/features/quests/data/quest_clue.dart';
import 'package:world_quest/features/quests/data/quest_generator.dart';
import 'package:world_quest/features/quests/data/quest_provider.dart';
import 'package:world_quest/features/quests/data/seed_quests.dart';

import '../../../core/widgets/gradient_background.dart';

class QuestScreen extends StatefulWidget {
  /// The quest to show. Null shows the nearest unfinished one.
  final String? questId;

  const QuestScreen({super.key, this.questId});

  @override
  State<QuestScreen> createState() => _QuestScreenState();
}

class _QuestScreenState extends State<QuestScreen> {
  final _handle = TextEditingController();
  bool _generating = false;

  Future<void> _generate() async {
    setState(() => _generating = true);
    var message = 'New AI quest saved!';
    try {
      await generateQuest(['algorithms', 'AI']);
      if (mounted) await context.read<QuestProvider>().load();
    } catch (e) {
      debugPrint('AI ERROR: $e');
      message = 'Failed: $e';
    }
    if (!mounted) return;
    setState(() => _generating = false);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<QuestProvider>().load();
    });
  }

  @override
  void dispose() {
    _handle.dispose();
    super.dispose();
  }

  Future<void> _submit({int? answer}) async {
    final message = await context.read<QuestProvider>().submit(
      answer: answer,
      handle: _handle.text,
    );
    if (!mounted || message.isEmpty) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _seed() async {
    try {
      await seedQuests();
      if (mounted) await context.read<QuestProvider>().load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Upload failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final quests = context.watch<QuestProvider>();
    final id = widget.questId;
    final q = id == null ? quests.next : quests.byId(id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('The adventure'),
        actions: [
          IconButton(
            icon: _generating
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.auto_awesome),
            onPressed: _generating ? null : _generate,
          ),
          IconButton(
            icon: const Icon(Icons.upload),
            onPressed: () async {
              try {
                await seedQuests();
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Quests uploaded')),
                );
                context.read<QuestProvider>().load();
              } catch (e) {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text('Upload failed: $e')));
              }
            },
          ),
        ],
      ),
      body: GradientBackground(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            if (quests.loading)
              const Center(child: CircularProgressIndicator())
            else if (quests.error != null) ...[
              Text(quests.error!),
              TextButton(onPressed: quests.load, child: const Text('Retry')),
            ] else if (q == null) ...[
              const Text('No quest to show.'),
              ElevatedButton(
                onPressed: _seed,
                child: const Text('Upload test quests'),
              ),
            ] else ...[
              Text(q.title, style: Theme.of(context).textTheme.headlineMedium),
              Text(q.description),
              Text(
                '${q.place} · ${q.difficulty} · '
                '${q.seconds ~/ 60} min · +${q.points} pts',
              ),
              const SizedBox(height: 16),
              if (quests.isDone(q))
                const Text('✓ Completed')
              else if (quests.active?.id != q.id) ...[
                Text(
                  quests.position == null
                      ? 'Finding you...'
                      : '${quests.distanceTo(q)!.round()} m away '
                            '(start within ${q.radius.round()} m)',
                ),
                ElevatedButton(
                  onPressed: quests.canStart(q) ? () => quests.start(q) : null,
                  child: const Text('Start quest'),
                ),
              ] else ...[
                QuestTimerCard(
                  key: ValueKey(quests.startedAt),
                  totalSeconds: q.seconds,
                  initialRemainingSeconds: quests.secondsLeft,
                ),
                if (q.type == 'codeforces') ...[
                  Text(
                    'Solve Codeforces ${q.contestId}${q.problemIndex}, '
                    'then check.',
                  ),
                  TextField(
                    controller: _handle,
                    decoration: const InputDecoration(
                      labelText: 'Codeforces handle',
                    ),
                  ),
                  ElevatedButton(
                    onPressed: quests.busy ? null : () => _submit(),
                    child: const Text('Check my solution'),
                  ),
                ] else
                  QuestClueCard(
                    key: ValueKey(q.id),
                    clueLabel: 'CLUE 01',
                    riddle: q.riddle,
                    question: q.question,
                    options: q.options,
                    hint: q.hint,
                    onSubmit: (i) => _submit(answer: i),
                  ),
                TextButton(
                  onPressed: quests.cancel,
                  child: const Text('Give up'),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
