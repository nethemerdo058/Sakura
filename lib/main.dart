import 'package:flutter/material.dart';

void main() => runApp(const SakuraApp());

class SakuraApp extends StatelessWidget {
  const SakuraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sakura',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFFFE5C86),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFE5C86)),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _userCtrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.local_florist, size: 80, color: Color(0xFFFE5C86)),
            const SizedBox(height: 12),
            const Text('SAKURA', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Color(0xFFFE5C86))),
            const SizedBox(height: 32),
            TextField(controller: _userCtrl, decoration: const InputDecoration(labelText: 'Kullanici Adi', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            const TextField(obscureText: true, decoration: InputDecoration(labelText: 'Sifre', border: OutlineInputBorder())),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFE5C86), foregroundColor: Colors.white),
                onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen(username: _userCtrl.text.isEmpty ? 'sakura_user' : _userCtrl.text))),
                child: const Text('Giris Yap', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final String username;
  const HomeScreen({super.key, required this.username});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _idx = 0;
  final List<Map<String, dynamic>> _posts = [
    {'user': 'sakura_official', 'desc': 'Sakura Sosyal Medyaya Hos Geldiniz!', 'likes': 142, 'liked': false, 'color': const Color(0xFFFFD1DC)},
    {'user': 'ethem_dev', 'desc': 'Ilk APK uygulamamiz yayinda!', 'likes': 89, 'liked': false, 'color': const Color(0xFFFFB7C5)},
  ];

  void _addPost(String desc) {
    setState(() {
      _posts.insert(0, {'user': widget.username, 'desc': desc, 'likes': 1, 'liked': true, 'color': const Color(0xFFFE5C86)});
      _idx = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ListView(
        children: [
          SizedBox(
            height: 95,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 8,
              itemBuilder: (_, i) => Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    CircleAvatar(radius: 26, backgroundColor: const Color(0xFFFE5C86), child: Text('S${i + 1}', style: const TextStyle(color: Colors.white))),
                    const SizedBox(height: 4),
                    Text(i == 0 ? 'Hikayem' : 'Uye $i', style: const TextStyle(fontSize: 11)),
                  ],
                ),
              ),
            ),
          ),
          const Divider(height: 1),
          ..._posts.map((p) => Card(
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  leading: const CircleAvatar(backgroundColor: Color(0xFFFE5C86), child: Icon(Icons.person, color: Colors.white)),
                  title: Text(p['user'], style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                GestureDetector(
                  onDoubleTap: () => setState(() { if (!p['liked']) { p['liked'] = true; p['likes']++; } }),
                  child: Container(height: 220, width: double.infinity, color: p['color'], child: const Icon(Icons.image, size: 70, color: Colors.white)),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(p['liked'] ? Icons.favorite : Icons.favorite_border, color: const Color(0xFFFE5C86)),
                      onPressed: () => setState(() { p['liked'] = !p['liked']; p['likes'] += p['liked'] ? 1 : -1; }),
                    ),
                    Text('${p['likes']} begeni'),
                  ],
                ),
                Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 12), child: Text(p['desc'])),
              ],
            ),
          )),
        ],
      ),
      GridView.builder(
        padding: const EdgeInsets.all(4),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 4, mainAxisSpacing: 4),
        itemCount: 18,
        itemBuilder: (_, i) => Container(color: Color.lerp(const Color(0xFFFFD1DC), const Color(0xFFFE5C86), (i % 5) / 5), child: const Icon(Icons.photo, color: Colors.white)),
      ),
      CreatePostView(onPost: _addPost),
      Column(
        children: [
          const SizedBox(height: 24),
          const CircleAvatar(radius: 42, backgroundColor: Color(0xFFFE5C86), child: Icon(Icons.person, size: 42, color: Colors.white)),
          const SizedBox(height: 10),
          Text('@${widget.username}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(children: [Text('${_posts.length}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), const Text('Gonderi')]),
              const Column(children: [Text('1.2B', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), Text('Takipci')]),
              const Column(children: [Text('240', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), Text('Takip')]),
            ],
          ),
          const Divider(height: 32),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 2, mainAxisSpacing: 2),
              itemCount: _posts.length,
              itemBuilder: (_, i) => Container(color: _posts[i]['color'], child: const Icon(Icons.image, color: Colors.white)),
            ),
          ),
        ],
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('SAKURA'), backgroundColor: const Color(0xFFFE5C86), foregroundColor: Colors.white),
      body: pages[_idx],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _idx,
        onTap: (i) => setState(() => _idx = i),
        selectedItemColor: const Color(0xFFFE5C86),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Akis'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Kesfet'),
          BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: 'Paylas'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

class CreatePostView extends StatefulWidget {
  final Function(String) onPost;
  const CreatePostView({super.key, required this.onPost});
  @override
  State<CreatePostView> createState() => _CreatePostViewState();
}

class _CreatePostViewState extends State<CreatePostView> {
  final _ctrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          TextField(controller: _ctrl, maxLines: 4, decoration: const InputDecoration(hintText: 'Bir seyler yaz...', border: OutlineInputBorder())),
          const SizedBox(height: 16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFE5C86), foregroundColor: Colors.white),
            onPressed: () { if (_ctrl.text.isNotEmpty) { widget.onPost(_ctrl.text); _ctrl.clear(); } },
            child: const Text('Gonderi Paylas'),
          ),
        ],
      ),
    );
  }
}
