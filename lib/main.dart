import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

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
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFE5C86)),
        fontFamily: 'Croogla4F',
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
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset('Slogo.png', width: 96, height: 96, fit: BoxFit.cover),
              ),
              const SizedBox(height: 16),
              const Text('SAKURA', style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Color(0xFFFE5C86), letterSpacing: 2)),
              const SizedBox(height: 36),
              TextField(
                controller: _userCtrl,
                decoration: InputDecoration(
                  hintText: 'Kullanici adi veya e-posta',
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Sifre',
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFE5C86),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (ctx) => HomeScreen(username: _userCtrl.text.isEmpty ? 'neco58' : _userCtrl.text)),
                  ),
                  child: const Text('Giris Yap', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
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
    {
      'user': 'sakura_official',
      'desc': 'Yeni nesil sosyal medya deneyimi Sakura ile basladi!',
      'likes': 1420,
      'liked': false,
      'saved': false,
      'comments': ['Harika gorunuyor!', 'Tasarim cok sik olmus'],
      'imagePath': null,
      'color': const Color(0xFFFFD1DC),
    },
    {
      'user': 'ethem_dev',
      'desc': 'Kendi sosyal medya uygulamamizi gelistirdik!',
      'likes': 894,
      'liked': true,
      'saved': true,
      'comments': ['Tebrikler!'],
      'imagePath': null,
      'color': const Color(0xFFFF9EB5),
    },
  ];

  final List<Map<String, dynamic>> _reels = [
    {'user': 'sakura_reels', 'title': 'Bahar esintisi #sakura #kesfet', 'likes': '12.4B', 'comments': '342', 'liked': false, 'color': const Color(0xFF2B192E)},
    {'user': 'neco58', 'title': 'Kodlama gecesi #flutter #app', 'likes': '8.9B', 'comments': '128', 'liked': true, 'color': const Color(0xFF4A1936)},
    {'user': 'design_tr', 'title': 'Minimalist pembe estetik #uiux', 'likes': '45.1B', 'comments': '910', 'liked': false, 'color': const Color(0xFF6E1E4A)},
  ];

  void _addPost(String desc, String? imagePath) {
    setState(() {
      _posts.insert(0, {
        'user': widget.username,
        'desc': desc,
        'likes': 1,
        'liked': true,
        'saved': false,
        'comments': <String>[],
        'imagePath': imagePath,
        'color': const Color(0xFFFE5C86),
      });
      _idx = 0;
    });
  }

  void _showComments(Map<String, dynamic> post) {
    final ctrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom, left: 16, right: 16, top: 16),
          child: SizedBox(
            height: 360,
            child: Column(
              children: [
                const Text('Yorumlar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const Divider(),
                Expanded(
                  child: ListView.builder(
                    itemCount: (post['comments'] as List).length,
                    itemBuilder: (BuildContext context, int index) => ListTile(
                      leading: const CircleAvatar(radius: 14, backgroundColor: Color(0xFFFE5C86), child: Icon(Icons.person, size: 14, color: Colors.white)),
                      title: Text(post['comments'][index], style: const TextStyle(fontSize: 14)),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(child: TextField(controller: ctrl, decoration: const InputDecoration(hintText: 'Yorum ekle...'))),
                    IconButton(
                      icon: const Icon(Icons.send, color: Color(0xFFFE5C86)),
                      onPressed: () {
                        if (ctrl.text.isNotEmpty) {
                          setModalState(() => (post['comments'] as List).add(ctrl.text));
                          setState(() {});
                          ctrl.clear();
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isReels = _idx == 3;

    final pages = [
      // 1. ANA AKIS
      ListView(
        children: [
          SizedBox(
            height: 102,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              itemCount: 8,
              itemBuilder: (BuildContext context, int index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(2.5),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(colors: [Color(0xFFFE5C86), Color(0xFFFF9A9E)]),
                      ),
                      child: CircleAvatar(
                        radius: 27,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color(0xFFFFE4EC),
                          child: index == 0
                              ? Image.asset('Slogo.png', width: 32, height: 32)
                              : Text('U$index', style: const TextStyle(color: Color(0xFFFE5C86), fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(index == 0 ? 'Hikayen' : 'uye_$index', style: const TextStyle(fontSize: 11)),
                  ],
                ),
              ),
            ),
          ),
          const Divider(height: 1, thickness: 0.5),
          ..._posts.map((p) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(
                    dense: true,
                    leading: CircleAvatar(
                      radius: 17,
                      backgroundColor: const Color(0xFFFFE4EC),
                      child: ClipOval(child: Image.asset('Slogo.png', width: 26, height: 26, fit: BoxFit.cover)),
                    ),
                    title: Text(p['user'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    trailing: const Icon(Icons.more_vert, size: 20),
                  ),
                  GestureDetector(
                    onDoubleTap: () => setState(() {
                      if (!p['liked']) {
                        p['liked'] = true;
                        p['likes']++;
                      }
                    }),
                    child: p['imagePath'] != null
                        ? Image.file(File(p['imagePath']), height: 320, width: double.infinity, fit: BoxFit.cover)
: Container(
height: 300,
width: double.infinity,
color: p['color'],
child: Center(child: Image.asset('Slogo.png', width: 90, height: 90)),
),
),
Padding(
padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
child: Row(
children: [
IconButton(
icon: Icon(p['liked'] ? Icons.favorite : Icons.favorite_border, color: p['liked'] ? const Color(0xFFFE5C86) : Colors.black87, size: 26),
onPressed: () => setState(() {
p['liked'] = !p['liked'];
p['likes'] += p['liked'] ? 1 : -1;
}),
),
IconButton(
icon: const Icon(Icons.chat_bubble_outline, size: 24),
onPressed: () => _showComments(p),
),
IconButton(icon: const Icon(Icons.send_outlined, size: 24), onPressed: () {}),
const Spacer(),
IconButton(
icon: Icon(p['saved'] ? Icons.bookmark : Icons.bookmark_border, size: 25),
onPressed: () => setState(() => p['saved'] = !p['saved']),
),
],
),
),
Padding(
padding: const EdgeInsets.symmetric(horizontal: 16),
child: Text('${p['likes']} begenme', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
),
Padding(
padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
child: RichText(
text: TextSpan(
style: const TextStyle(color: Colors.black87, fontFamily: 'Croogla4F', fontSize: 13),
children: [
TextSpan(text: '${p['user']} ', style: const TextStyle(fontWeight: FontWeight.bold)),
TextSpan(text: p['desc']),
],
),
),
),
],
)),
],
),
// 2. KESFET
Column(
children: [
Padding(
padding: const EdgeInsets.all(10),
child: TextField(
decoration: InputDecoration(
hintText: 'Ara...',
prefixIcon: const Icon(Icons.search),
filled: true,
fillColor: Colors.grey.shade100,
contentPadding: EdgeInsets.zero,
border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
),
),
),
Expanded(
child: GridView.builder(
gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 2, mainAxisSpacing: 2),
itemCount: 21,
itemBuilder: (BuildContext context, int index) => Container(
color: Color.lerp(const Color(0xFFFFD1DC), const Color(0xFFFE5C86), (index % 6) / 6),
child: const Icon(Icons.play_circle_outline, color: Colors.white70, size: 32),
),
),
),
],
),
// 3. YENI GONDERI PAYLASMA
CreatePostView(onPost: _addPost),
// 4. REELS / SHORTS
PageView.builder(
scrollDirection: Axis.vertical,
itemCount: _reels.length,
itemBuilder: (BuildContext context, int index) {
final r = _reels[index];
return Container(
color: r['color'],
child: Stack(
children: [
Center(
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
const Icon(Icons.play_arrow_rounded, size: 90, color: Colors.white54),
const SizedBox(height: 8),
Text('Sakura Reels #${index + 1}', style: const TextStyle(color: Colors.white70, fontSize: 16)),
],
),
),
Positioned(
right: 14,
bottom: 30,
child: Column(
children: [
IconButton(
icon: Icon(r['liked'] ? Icons.favorite : Icons.favorite_border, color: r['liked'] ? const Color(0xFFFE5C86) : Colors.white, size: 32),
onPressed: () => setState(() => r['liked'] = !r['liked']),
),
Text(r['likes'], style: const TextStyle(color: Colors.white, fontSize: 12)),
const SizedBox(height: 16),
const Icon(Icons.chat_bubble_outline, color: Colors.white, size: 30),
const SizedBox(height: 4),
Text(r['comments'], style: const TextStyle(color: Colors.white, fontSize: 12)),
const SizedBox(height: 16),
const Icon(Icons.send_outlined, color: Colors.white, size: 28),
],
),
),
Positioned(
left: 16,
bottom: 28,
right: 70,
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
CircleAvatar(radius: 16, child: ClipOval(child: Image.asset('Slogo.png', fit: BoxFit.cover))),
const SizedBox(width: 8),
Text('@${r['user']}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
const SizedBox(width: 10),
Container(
padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
decoration: BoxDecoration(border: Border.all(color: Colors.white), borderRadius: BorderRadius.circular(6)),
child: const Text('Takip Et', style: TextStyle(color: Colors.white, fontSize: 11)),
),
],
),
const SizedBox(height: 10),
Text(r['title'], style: const TextStyle(color: Colors.white, fontSize: 14)),
],
),
),
],
),
);
},
),
// 5. PROFIL SAYFASI
Column(
children: [
Padding(
padding: const EdgeInsets.all(16),
child: Row(
children: [
CircleAvatar(
radius: 40,
backgroundColor: const Color(0xFFFFE4EC),
child: ClipOval(child: Image.asset('Slogo.png', width: 74, height: 74, fit: BoxFit.cover)),
),
Expanded(
child: Row(
mainAxisAlignment: MainAxisAlignment.spaceEvenly,
children: [
Column(children: [Text('${_posts.length}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), const Text('Gonderi')]),
const Column(children: [Text('1.2B', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), Text('Takipci')]),
const Column(children: [Text('240', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), Text('Takip')]),
],
),
),
],
),
),
Padding(
padding: const EdgeInsets.symmetric(horizontal: 16),
child: Align(
alignment: Alignment.centerLeft,
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text('@${widget.username}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
const SizedBox(height: 2),
const Text('Sakura Resmi Icerik Ureticisi', style: TextStyle(fontSize: 13, color: Colors.black54)),
],
),
),
),
const SizedBox(height: 14),
const Divider(height: 1),
Expanded(
child: GridView.builder(
gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 2, mainAxisSpacing: 2),
itemCount: _posts.length,
itemBuilder: (BuildContext context, int index) {
final item = _posts[index];
if (item['imagePath'] != null) {
return Image.file(File(item['imagePath']), fit: BoxFit.cover);
}
return Container(color: item['color'], child: Center(child: Image.asset('Slogo.png', width: 40, height: 40)));
},
),
),
],
),
];
return Scaffold(
appBar: isReels
? null
: AppBar(
backgroundColor: Colors.white,
surfaceTintColor: Colors.white,
elevation: 0.5,
title: Row(
children: [
ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.asset('Slogo.png', width: 30, height: 30)),
const SizedBox(width: 8),
const Text('SAKURA', style: TextStyle(color: Color(0xFFFE5C86), fontWeight: FontWeight.bold, fontSize: 22, letterSpacing: 1.2)),
],
),
actions: [
IconButton(icon: const Icon(Icons.favorite_border, color: Colors.black87), onPressed: () {}),
IconButton(icon: const Icon(Icons.maps_ugc_outlined, color: Colors.black87), onPressed: () {}),
],
),
body: pages[_idx],
bottomNavigationBar: BottomNavigationBar(
currentIndex: _idx,
onTap: (int index) => setState(() => _idx = index),
backgroundColor: isReels ? Colors.black : Colors.white,
selectedItemColor: const Color(0xFFFE5C86),
unselectedItemColor: isReels ? Colors.white60 : Colors.black54,
showSelectedLabels: false,
showUnselectedLabels: false,
type: BottomNavigationBarType.fixed,
items: const [
BottomNavigationBarItem(icon: Icon(Icons.home_filled, size: 28), label: 'Akis'),
BottomNavigationBarItem(icon: Icon(Icons.search, size: 28), label: 'Kesfet'),
BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined, size: 28), label: 'Paylas'),
BottomNavigationBarItem(icon: Icon(Icons.movie_creation_outlined, size: 28), label: 'Reels'),
BottomNavigationBarItem(icon: Icon(Icons.person_outline, size: 28), label: 'Profil'),
],
),
);
}
}
class CreatePostView extends StatefulWidget {
final void Function(String desc, String? path) onPost;
const CreatePostView({super.key, required this.onPost});
@override
State createState() => _CreatePostViewState();
}
class _CreatePostViewState extends State {
final _ctrl = TextEditingController();
String? _pickedPath;
Future _pickImage() async {
final picker = ImagePicker();
final file = await picker.pickImage(source: ImageSource.gallery);
if (file != null) setState(() => _pickedPath = file.path);
}
@override
Widget build(BuildContext context) {
return SingleChildScrollView(
padding: const EdgeInsets.all(20),
child: Column(
children: [
GestureDetector(
onTap: _pickImage,
child: Container(
height: 220,
width: double.infinity,
decoration: BoxDecoration(
color: const Color(0xFFFFF0F4),
borderRadius: BorderRadius.circular(16),
border: Border.all(color: const Color(0xFFFE5C86).withOpacity(0.4)),
),
child: _pickedPath != null
? ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.file(File(_pickedPath!), fit: BoxFit.cover))
: const Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Icon(Icons.add_photo_alternate_outlined, size: 48, color: Color(0xFFFE5C86)),
SizedBox(height: 8),
Text('Galeriden Fotograf Sec', style: TextStyle(color: Color(0xFFFE5C86), fontWeight: FontWeight.bold)),
],
),
),
),
const SizedBox(height: 16),
TextField(
controller: _ctrl,
maxLines: 3,
decoration: InputDecoration(
hintText: 'Aciklama yaz...',
filled: true,
fillColor: Colors.grey.shade100,
border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
),
),
const SizedBox(height: 16),
SizedBox(
width: double.infinity,
height: 48,
child: ElevatedButton(
style: ElevatedButton.styleFrom(
backgroundColor: const Color(0xFFFE5C86),
foregroundColor: Colors.white,
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
),
onPressed: () {
if (_ctrl.text.isNotEmpty || _pickedPath != null) {
widget.onPost(_ctrl.text.isEmpty ? 'Yeni fotograf' : _ctrl.text, _pickedPath);
_ctrl.clear();
setState(() => _pickedPath = null);
}
},
child: const Text('Paylas', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
),
),
],
),
);
}
}
