import 'package:flutter/material.dart';

class StoriesPage extends StatelessWidget {
  const StoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffe55c86),
      body: Center(
        child: Text(
          'Hikayeler',
          style: TextStyle(
            fontFamily: 'Croogla4F',
            fontSize: 28,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}