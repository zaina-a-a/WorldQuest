import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:world_quest/features/quests/data/quest_provider.dart';
import 'package:world_quest/features/quests/screens/quest_screen.dart';
// adjust to your QuestScreen path
import 'package:world_quest/features/quests/screens/quest_screen.dart';

class LiveQuestList extends StatefulWidget {
  const LiveQuestList({super.key});

  @override
  State<LiveQuestList> createState() => _LiveQuestListState();
}

class _LiveQuestListState extends State<LiveQuestList> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<QuestProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<QuestProvider>();
    if (provider.loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (provider.error != null) return Text(provider.error!);
    if (provider.quests.isEmpty) return const Text('No quests yet.');

    return Column(
      children: [
        for (final q in provider.quests)
          Card(
            child: ListTile(
              title: Text(q.title),
              subtitle: Text('${q.place} · ${q.difficulty} · +${q.points} pts'),
              trailing: Icon(
                provider.isDone(q) ? Icons.check_circle : Icons.chevron_right,
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => QuestScreen(questId: q.id)),
              ),
            ),
          ),
      ],
    );
  }
}
