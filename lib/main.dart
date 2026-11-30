import 'package:flutter/material.dart';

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
          bodyLarge: TextStyle(color: Colors.black87),
          bodyMedium: TextStyle(color: Colors.black87),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

// ========== LOGIN SCREEN ==========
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
            const Text(
              'Sakura',
              style: TextStyle(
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
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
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

// ========== HOME SCREEN (Main Feed) ==========
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    StoriesPage(),
    ExplorePage(),
    CreatePostPage(),
    ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xffe55c86),
        unselectedItemColor: Colors.grey,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.stories),
            label: 'Solar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Keşfet',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.post_add),
            label: 'Paylaş',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// ========== STORIES SCREEN ==========
class StoriesPage extends StatelessWidget {
  const StoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffe55c86),
      body: Center(
        child: const Text(
          'Hikayeler',
          style: TextStyle(
            fontSize: 28,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

// ========== EXPLORE SCREEN ==========
class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: const Text(
          'Keşfet',
          style: TextStyle(
            fontSize: 28,
            color: Color(0xffe55c86),
          ),
        ),
      ),
    );
  }
}

// ========== CREATE POST SCREEN ==========
class CreatePostPage extends StatelessWidget {
  const CreatePostPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Color(0xffe55c86),
        title: const Text(
          'Yeni Paylaşım',
        ),
        elevation: 0,
      ),
      body: const Center(
        child: Text(
          'Paylaşım Oluşturma Ekranı',
          style: TextStyle(
            fontSize: 24,
            color: Color(0xffe55c86),
          ),
        ),
      ),
    );
  }
}

// ========== PROFILE SCREEN ==========
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xffe55c86),
        foregroundColor: Colors.white,
        title: const Text(
          'Profil',
        ),
      ),
      body: const Center(
        child: Text(
          'Profil Ekranı',
          style: TextStyle(
            fontSize: 24,
            color: Color(0xffe55c86),
          ),
        ),
      ),
    );
  }
}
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