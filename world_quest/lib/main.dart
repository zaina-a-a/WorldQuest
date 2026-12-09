import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:world_quest/core/theme/app_theme.dart';
import 'package:world_quest/on_boarding/screens/welcome.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const Welcome(),
    ),
  );
}
