import 'package:sakura/screens/home_screen.dart';
import 'package:sakura/screens/stories_screen.dart';
import 'package:sakura/screens/explore_screen.dart';
import 'package:sakura/screens/create_post_screen.dart';
import 'package:sakura/screens/profile_screen.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Sakura',
              style: TextStyle(
                fontFamily: 'Croogla4F',
                fontSize: 72,
                color: Color(0xffe55c86),
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Giriş Yap',
              style: TextStyle(
                fontSize: 24,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => HomeScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffe55c86),
                foregroundColor: Colors.white,
                minimumSize: const Size(200, 50),
              ),
              child: const Text('Giriş Yap'),
            ),
          ],
        ),
      ),
    );
  }
}
