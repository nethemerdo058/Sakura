import 'package:flutter/material.dart';

class CreatePostPage extends StatelessWidget {
  const CreatePostPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Color(0xffe55c86),
        title: Text(
          'Yeni Paylaşım',
          style: TextStyle(fontFamily: 'Croogla4F'),
        ),
        elevation: 0,
      ),
      body: Center(
        child: Text(
          'Paylaşım Oluşturma Ekranı',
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