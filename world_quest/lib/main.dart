import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:world_quest/core/theme/theme_controller.dart';
import 'package:world_quest/core/providers/profile_provider.dart';

import 'package:world_quest/on_boarding/screens/welcome.dart';
import 'package:provider/provider.dart';
import 'package:world_quest/features/quests/data/quest_provider.dart';

//import 'package:firebase_core/firebase_core.dart';

late final ThemeController themeController;
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  debugPrint('1: starting');
  await Firebase.initializeApp();
  debugPrint('2: Firebase ready');
  themeController = await ThemeController.load();
  debugPrint('3: theme ready');
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
        ChangeNotifierProvider(create: (_) => QuestProvider()),
      ],
      child: const MyApp(), // your app widget
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeController,
      builder: (context, _) => MaterialApp(
        theme: themeController.themeData,
        home: const Welcome(), // <- your actual welcome class, as it is today
      ),
    );
  }
}
