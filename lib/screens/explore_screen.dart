import 'package:flutter/material.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Text(
          'Keşfet',
          style: TextStyle(
            fontFamily: 'Croogla4F',
            fontSize: 28,
            color: Color(0xffe55c86),
          ),
        ),
      ),
    );
  }
}