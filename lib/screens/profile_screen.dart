import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xffe55c86),
        foregroundColor: Colors.white,
        title: Text(
          'Profil',
          style: TextStyle(fontFamily: 'Croogla4F'),
        ),
      ),
      body: Center(
        child: Text(
          'Profil Ekranı',
          style: TextStyle(
            fontFamily: 'Croogla4F',
            fontSize: 24,
            color: Color(0xffe55c86),
          ),
        ),
      ),
    );
  }
}