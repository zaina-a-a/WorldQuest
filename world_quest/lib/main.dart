import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:world_quest/core/theme/theme_controller.dart';
import 'package:world_quest/on_boarding/screens/welcome.dart';
import 'package:firebase_core/firebase_core.dart';

late final ThemeController themeController;
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  themeController = await ThemeController.load();
  runApp(const MyApp());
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
