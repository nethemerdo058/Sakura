import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/stories_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/create_post_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const SakuraApp());
}

class SakuraApp extends StatelessWidget {
  const SakuraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sakura',
      theme: ThemeData(
        primaryColor: Color(0xffe55c86),
        scaffoldBackgroundColor: Colors.white,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontFamily: 'Croogla4F'),
          bodyMedium: TextStyle(fontFamily: 'Croogla4F'),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}