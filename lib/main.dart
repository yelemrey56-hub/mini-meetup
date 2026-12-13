import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

typedef JsonMap = Map<String, dynamic>;
typedef EventQuerySnap = QuerySnapshot<JsonMap>;
typedef EventDocSnap = DocumentSnapshot<JsonMap>;
typedef EventQueryDoc = QueryDocumentSnapshot<JsonMap>;
typedef UserDocSnap = DocumentSnapshot<JsonMap>;
typedef UserQuerySnap = QuerySnapshot<JsonMap>;
typedef MomentQuerySnap = QuerySnapshot<JsonMap>;
typedef MomentQueryDoc = QueryDocumentSnapshot<JsonMap>;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDnMXSPbha2bozJGdZaae11SlPFC2833Fg",
      appId: "1:798907922058:web:502df3987e098af7e0df73",
      messagingSenderId: "798907922058",
      projectId: "mini-meetup-1c620",
      authDomain: "mini-meetup-1c620.firebaseapp.com",
      storageBucket: "mini-meetup-1c620.firebasestorage.app",
    ),
  );
  await FirestoreSeeder.seedIfEmpty();
  runApp(const MiniMeetupApp());
}

class MiniMeetupApp extends StatelessWidget {
  const MiniMeetupApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Meetup',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: const Color(0xFF7C3AED),
        scaffoldBackgroundColor: const Color(0xFF0B1120),
      ),
      home: const LoginScreen(),
    );
  }
}

class AppUser {
  final String name;
  final String email;
  final String city;
  final String department;
  final String interest;
  final String bio;
  final String photoUrl;
  final int bonusXp;
  final int trustScore;
  final List<String> friends;

  AppUser({
    required this.name,
    required this.email,
    required this.city,
    required this.department,
    required this.interest,
    this.bio = 'Yeni insanlar tanımayı ve etkinliklere katılmayı seviyorum.',
    this.photoUrl = '',
    this.bonusXp = 0,
    this.trustScore = 100,
    this.friends = const [],
  });

  factory AppUser.fromMap(JsonMap map) => AppUser(
        name: map['name'] ?? '',
        email: map['email'] ?? '',
        city: map['city'] ?? 'İstanbul',
        department: map['department'] ?? '',
        interest: map['interest'] ?? 'Yazılım',
        bio: map['bio'] ?? 'Yeni insanlar tanımayı ve etkinliklere katılmayı seviyorum.',
        photoUrl: map['photoUrl'] ?? '',
        bonusXp: (map['bonusXp'] is num) ? (map['bonusXp'] as num).toInt() : 0,
        trustScore: (map['trustScore'] is num) ? (map['trustScore'] as num).toInt().clamp(0, 100) : 100,
        friends: List<String>.from(map['friends'] ?? []),
      );
}

class FirestoreSeeder {
  static Future<void> seedIfEmpty() async {
    final db = FirebaseFirestore.instance;

    final seedUsers = [
      {
        'name': 'Emre Yel',
        'email': 'emre.yel@beykent.edu.tr',
        'password': '123',
        'city': 'İstanbul',
        'department': 'Bilgisayar Mühendisliği • 4. Sınıf',
        'interest': 'Yazılım',
        'photoUrl': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=300',
        'bio': 'Flutter & Firebase geliştiricisi 💻 | Kampüs içi etkinlikler.',
        'bonusXp': 0,
        'trustScore': 100,
        'friends': ['mert.yilmaz@demo.com'],
      },
      {
        'name': 'Mert Yılmaz',
        'email': 'mert.yilmaz@demo.com',
        'password': '123',
        'city': 'İstanbul',
        'department': 'Yazılım Mühendisliği',
        'interest': 'Oyun',
        'photoUrl': 'https://images.unsplash.com/photo-1527980965255-d3b416303d12?w=300',
        'bio': 'Kutu oyunları 🎲 | Kahve ve mobil uygulama sohbetleri.',
        'bonusXp': 20,
        'trustScore': 95,
        'friends': ['emre.yel@beykent.edu.tr'],
      },
      {
        'name': 'Selin Demir',
        'email': 'selin.demir@demo.com',
        'password': '123',
        'city': 'İstanbul',
        'department': 'Endüstri Mühendisliği',
        'interest': 'Kahve & Sohbet',
        'photoUrl': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=300',
        'bio': 'Kütüphane çalışma grupları ve filtre kahve ☕',
        'bonusXp': 0,
        'trustScore': 100,
        'friends': [],
      },
      {
        'name': 'Kaan Arslan',
        'email': 'kaan.arslan@demo.com',
        'password': '123',
        'city': 'İstanbul',
        'department': 'Spor Bilimleri',
        'interest': 'Spor',
        'photoUrl': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300',
        'bio': 'Akşam 6v6 maçlarının değişmez organizatörü 🏆',
        'bonusXp': 40,
        'trustScore': 100,
        'friends': [],
      },
      {
        'name': 'Burak Aydın',
        'email': 'burak.aydin@demo.com',
        'password': '123',
        'city': 'İstanbul',
        'department': 'İşletme • 3. Sınıf',
        'interest': 'Spor',
        'photoUrl': '',
        'bio': 'Son dakika işlerim çıkabiliyor, kusura bakmayın 😅',
        'bonusXp': 0,
        'trustScore': 50,
        'friends': [],
      },
      {
        'name': 'Zeynep Kaya',
        'email': 'zeynep.kaya@demo.com',
        'password': '123',
        'city': 'Ankara',
        'department': 'Mimarlık • Ankara',
        'interest': 'Kahve & Sohbet',
        'photoUrl': 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=300',
        'bio': 'Ankara Kızılay & Bahçeli buluşmaları ✨',
        'bonusXp': 20,
        'trustScore': 100,
        'friends': [],
      },
    ];

    for (final u in seedUsers) {
      final email = u['email'] as String;
      final snap = await db.collection('users').doc(email).get();
      if (!snap.exists) {
        await db.collection('users').doc(email).set(u);
      }
    }

    final eventsSnap = await db.collection('events').limit(1).get();
    if (eventsSnap.docs.isEmpty) {
      final initialEvents = [
        {
          'title': 'Flutter & Mobil Geliştirme Kahvesi',
          'category': 'Yazılım',
          'city': 'İstanbul',
          'location': 'Ayazağa Kampüs Kafe',
          'district': 'Sarıyer',
          'distance': '450 m',
          'cost': 'Ücretsiz',
          'mapX': 0.62,
          'mapY': 0.28,
          'date': '10 Aralık 2026 • 15:30',
          'description': 'Flutter projeleri, Firebase bağlantısı ve staj deneyimleri üzerine buluşma.',
          'organizer': 'Emre Yel',
          'organizerEmail': 'emre.yel@beykent.edu.tr',
          'participants': 3,
          'maxParticipants': 12,
          'joinedEmails': ['emre.yel@beykent.edu.tr', 'mert.yilmaz@demo.com', 'selin.demir@demo.com'],
          'waitlistEmails': [],
          'pendingEmails': ['burak.aydin@demo.com'],
          'checkedInNames': ['Mert Yılmaz'],
          'mvpVotes': {'mert_yilmaz@demo_com': 2},
          'pollVotes': {'emre_yel@beykent_edu_tr': 0, 'mert_yilmaz@demo_com': 0},
          'messages': [
            {'sender': 'Emre Yel', 'text': 'Arkadaşlar üst kattaki büyük masadayız.', 'time': '15:10'},
            {'sender': 'Mert Yılmaz', 'text': '5 dakikaya geliyorum!', 'time': '15:14'},
          ],
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'title': 'Akşam 6v6 Halı Saha Maçı',
          'category': 'Spor',
          'city': 'İstanbul',
          'location': 'Sultangazi Spor Tesisleri',
          'district': 'Sultangazi',
          'distance': '1.2 km',
          'cost': '160 ₺ / Kişi',
          'mapX': 0.26,
          'mapY': 0.34,
          'date': '11 Aralık 2026 • 20:00',
          'description': 'Saha ücreti kişi başı 160 TL. İptal ederseniz yedek sıradan oyuncu alınır.',
          'organizer': 'Kaan Arslan',
          'organizerEmail': 'kaan.arslan@demo.com',
          'participants': 11,
          'maxParticipants': 12,
          'joinedEmails': ['kaan.arslan@demo.com', 'mert.yilmaz@demo.com'],
          'waitlistEmails': [],
          'pendingEmails': [],
          'checkedInNames': ['Kaan Arslan'],
          'mvpVotes': {},
          'pollVotes': {'kaan_arslan@demo_com': 0},
          'messages': [
            {'sender': 'Kaan Arslan', 'text': 'Son 1 kişilik yer kaldı, yedek liste de aktif!', 'time': '14:20'},
          ],
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'title': 'Kutu Oyunları & Codenames Gecesi',
          'category': 'Oyun',
          'city': 'İstanbul',
          'location': 'Beşiktaş Kafe Sahne',
          'district': 'Beşiktaş',
          'distance': '3.4 km',
          'cost': '120 ₺ / Kişi',
          'mapX': 0.72,
          'mapY': 0.56,
          'date': '12 Aralık 2026 • 18:00',
          'description': 'Takım halinde Codenames ve strateji oyunları oynuyoruz.',
          'organizer': 'Mert Yılmaz',
          'organizerEmail': 'mert.yilmaz@demo.com',
          'participants': 5,
          'maxParticipants': 8,
          'joinedEmails': ['mert.yilmaz@demo.com'],
          'waitlistEmails': [],
          'pendingEmails': [],
          'checkedInNames': [],
          'mvpVotes': {},
          'pollVotes': {},
          'messages': [],
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'title': 'Kızılay Kafe Codenames & Sohbet',
          'category': 'Oyun',
          'city': 'Ankara',
          'location': 'Kızılay Konur Sokak Kafe',
          'district': 'Çankaya',
          'distance': '600 m',
          'cost': 'Ücretsiz',
          'mapX': 0.52,
          'mapY': 0.44,
          'date': '11 Aralık 2026 • 17:30',
          'description': 'Ankara üniversite öğrencileriyle kutu oyunları ve tanışma buluşması.',
          'organizer': 'Zeynep Kaya',
          'organizerEmail': 'zeynep.kaya@demo.com',
          'participants': 6,
          'maxParticipants': 10,
          'joinedEmails': ['zeynep.kaya@demo.com'],
          'waitlistEmails': [],
          'pendingEmails': [],
          'checkedInNames': ['Zeynep Kaya'],
          'mvpVotes': {},
          'pollVotes': {'zeynep_kaya@demo_com': 0},
          'messages': [
            {'sender': 'Zeynep Kaya', 'text': 'Bahçe kısmında masayı ayırttım!', 'time': '16:40'},
          ],
          'createdAt': FieldValue.serverTimestamp(),
        },
      ];
      for (final ev in initialEvents) {
        await db.collection('events').add(ev);
      }
    }

    final momentsSnap = await db.collection('moments').limit(1).get();
    if (momentsSnap.docs.isEmpty) {
      final initialMoments = [
        {
          'author': 'Emre Yel',
          'authorEmail': 'emre.yel@beykent.edu.tr',
          'eventTitle': 'Flutter & Mobil Geliştirme Kahvesi',
          'city': 'İstanbul',
          'caption': 'Firebase canlı veritabanı entegrasyonu sonrası ekip kahvesi ☕💻',
          'imageUrl': 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800',
          'likedBy': ['emre.yel@beykent.edu.tr', 'mert.yilmaz@demo.com', 'selin.demir@demo.com'],
          'comments': [
            {'sender': 'Mert Yılmaz', 'text': 'Efsane oturumdu kanka 👏'},
          ],
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'author': 'Kaan Arslan',
          'authorEmail': 'kaan.arslan@demo.com',
          'eventTitle': 'Akşam 6v6 Halı Saha Maçı',
          'city': 'İstanbul',
          'caption': 'Son dakika golüyle 7-6 kazandık, haftaya rövanş var! ⚽🔥',
          'imageUrl': 'https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=800',
          'likedBy': ['kaan.arslan@demo.com', 'emre.yel@beykent.edu.tr'],
          'comments': [],
          'createdAt': FieldValue.serverTimestamp(),
        },
      ];
      for (final m in initialMoments) {
        await db.collection('moments').add(m);
      }
    }
  }
}

Color getCategoryColor(String category) {
  switch (category) {
    case 'Arkadaşlarım':
      return const Color(0xFF06B6D4);
    case 'Yazılım':
      return const Color(0xFF6366F1);
    case 'Spor':
      return const Color(0xFF10B981);
    case 'Kahve & Sohbet':
      return const Color(0xFFF59E0B);
    case 'Oyun':
      return const Color(0xFFEC4899);
    default:
      return const Color(0xFF8B5CF6);
  }
}

List<Color> getCategoryGradient(String category) {
  switch (category) {
    case 'Yazılım':
      return const [Color(0xFF4338CA), Color(0xFF6366F1), Color(0xFF38BDF8)];
    case 'Spor':
      return const [Color(0xFF047857), Color(0xFF10B981), Color(0xFF34D399)];
    case 'Kahve & Sohbet':
      return const [Color(0xFFB45309), Color(0xFFF59E0B), Color(0xFFFBBF24)];
    case 'Oyun':
      return const [Color(0xFF9D174D), Color(0xFFEC4899), Color(0xFFA855F7)];
    default:
      return const [Color(0xFF5B21B6), Color(0xFF8B5CF6)];
  }
}

IconData getCategoryIcon(String category) {
  switch (category) {
    case 'Arkadaşlarım':
      return Icons.people_alt_rounded;
    case 'Yazılım':
      return Icons.terminal_rounded;
    case 'Spor':
      return Icons.sports_soccer_rounded;
    case 'Kahve & Sohbet':
      return Icons.local_cafe_rounded;
    case 'Oyun':
      return Icons.sports_esports_rounded;
    default:
      return Icons.bolt_rounded;
  }
}

Color getTrustColor(int score) {
  if (score >= 80) return const Color(0xFF10B981);
  if (score >= 60) return const Color(0xFFF59E0B);
  return const Color(0xFFEF4444);
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;
  bool _loading = false;

  Future<void> _login() async {
    final email = _emailCtrl.text.trim().toLowerCase();
    final pass = _passCtrl.text.trim();
    if (email.isEmpty || pass.isEmpty) return;

    setState(() => _loading = true);
    try {
      final doc = await FirebaseFirestore.instance.collection('users').doc(email).get();
      if (!doc.exists || doc.data()?['password'] != pass) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(backgroundColor: Colors.redAccent, content: Text('E-posta veya şifre hatalı!')),
          );
        }
        return;
      }
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomeScreen(userEmail: email)),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0B1120), Color(0xFF1E1B4B), Color(0xFF4C1D95)],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Container(
              constraints: const BoxConstraints(maxWidth: 410),
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: const Color(0xFF162032).withOpacity(0.95),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: const Color(0xFF7C3AED).withOpacity(0.5), width: 1.5),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(colors: [Color(0xFF6366F1), Color(0xFFEC4899)]),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.hub_rounded, size: 38, color: Colors.white),
                  ),
                  const SizedBox(height: 14),
                  const Text('Mini Meetup', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.verified_user_rounded, size: 15, color: Color(0xFF10B981)),
                      SizedBox(width: 5),
                      Text('Güven Puanlı Akıllı Etkinlik Platformu', style: TextStyle(color: Color(0xFF10B981), fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 22),
                  TextField(
                    controller: _emailCtrl,
                    decoration: InputDecoration(
                      labelText: 'E-posta Adresi',
                      prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFFA78BFA)),
                      filled: true,
                      fillColor: const Color(0xFF0B1120),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _passCtrl,
                    obscureText: _obscure,
                    decoration: InputDecoration(
                      labelText: 'Şifre',
                      prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFFA78BFA)),
                      suffixIcon: IconButton(
                        icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      ),
                      filled: true,
                      fillColor: const Color(0xFF0B1120),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => setState(() {
                        _emailCtrl.text = 'emre.yel@beykent.edu.tr';
                        _passCtrl.text = '123';
                      }),
                      child: const Text('Demo Hesabı Doldur', style: TextStyle(color: Color(0xFF38BDF8), fontSize: 12)),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF7C3AED),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: _loading ? null : _login,
                      child: _loading
                          ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Text('Giriş Yap', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())),
                    child: const Text('Hesabın yok mu? Hemen Kayıt Ol', style: TextStyle(color: Color(0xFFEC4899), fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _deptCtrl = TextEditingController();
  final _photoCtrl = TextEditingController(text: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=300');
  final _bioCtrl = TextEditingController(text: 'Yeni insanlar tanımayı ve etkinliklere katılmayı seviyorum ✨');
  String _city = 'İstanbul';
  String _interest = 'Yazılım';
  bool _saving = false;

  Future<void> _register() async {
    final name = _nameCtrl.text.trim();
    final email = _emailCtrl.text.trim().toLowerCase();
    final pass = _passCtrl.text.trim();
    if (name.isEmpty || email.isEmpty || pass.isEmpty) return;

    setState(() => _saving = true);
    try {
      final dept = _deptCtrl.text.trim().isEmpty ? 'Üniversite Öğrencisi' : _deptCtrl.text.trim();
      await FirebaseFirestore.instance.collection('users').doc(email).set({
        'name': name,
        'email': email,
        'password': pass,
        'city': _city,
        'department': dept,
        'interest': _interest,
        'photoUrl': _photoCtrl.text.trim(),
        'bio': _bioCtrl.text.trim(),
        'bonusXp': 0,
        'trustScore': 100,
        'friends': [],
      });
      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => HomeScreen(userEmail: email)),
          (route) => false,
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Yeni Hesap Oluştur'), backgroundColor: const Color(0xFF1E1B4B)),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 410),
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFF162032),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFEC4899).withOpacity(0.4)),
            ),
            child: Column(
              children: [
                TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Ad Soyad', prefixIcon: Icon(Icons.person_outline))),
                const SizedBox(height: 10),
                TextField(controller: _emailCtrl, decoration: const InputDecoration(labelText: 'E-posta', prefixIcon: Icon(Icons.email_outlined))),
                const SizedBox(height: 10),
                TextField(controller: _passCtrl, obscureText: true, decoration: const InputDecoration(labelText: 'Şifre', prefixIcon: Icon(Icons.lock_outline))),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: _city,
                  decoration: const InputDecoration(labelText: 'Şehir', prefixIcon: Icon(Icons.location_city)),
                  items: ['İstanbul', 'Ankara', 'İzmir', 'Bursa', 'Antalya']
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setState(() => _city = v!),
                ),
                const SizedBox(height: 10),
                TextField(controller: _deptCtrl, decoration: const InputDecoration(labelText: 'Bölüm / Okul', prefixIcon: Icon(Icons.school_outlined))),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: _interest,
                  decoration: const InputDecoration(labelText: 'Favori Etkinlik Alanı', prefixIcon: Icon(Icons.auto_awesome)),
                  items: ['Yazılım', 'Spor', 'Kahve & Sohbet', 'Oyun']
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setState(() => _interest = v!),
                ),
                const SizedBox(height: 10),
                TextField(controller: _photoCtrl, decoration: const InputDecoration(labelText: 'Profil Fotoğrafı URL', prefixIcon: Icon(Icons.image_outlined))),
                const SizedBox(height: 10),
                TextField(controller: _bioCtrl, maxLines: 2, decoration: const InputDecoration(labelText: 'Profil Biyografisi (Bio)', prefixIcon: Icon(Icons.edit_note))),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: const Color(0xFFEC4899)),
                    onPressed: _saving ? null : _register,
                    child: _saving ? const CircularProgressIndicator() : const Text('Kaydı Tamamla ve Başla', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final String userEmail;
  const HomeScreen({super.key, required this.userEmail});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  String _selectedCategory = 'Tümü';
  String? _selectedCity;
  String _searchQuery = '';
  int _tabIndex = 0;
  bool _isMapView = false;
  int _selectedMapIndex = 0;
  late AnimationController _nitroAnimCtrl;

  final _categories = ['Tümü', 'Arkadaşlarım', 'Yazılım', 'Spor', 'Kahve & Sohbet', 'Oyun'];
  final _cities = ['İstanbul', 'Ankara', 'İzmir', 'Bursa', 'Antalya'];

  final _presetAvatars = [
    'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=300',
    'https://images.unsplash.com/photo-1527980965255-d3b416303d12?w=300',
    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300',
    'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=300',
    'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=300',
    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300',
  ];

  final _presetMomentPhotos = [
    'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800',
    'https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=800',
    'https://images.unsplash.com/photo-1610890716171-6b1bb98ffd09?w=800',
    'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=800',
  ];

  @override
  void initState() {
    super.initState();
    _nitroAnimCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
  }

  @override
  void dispose() {
    _nitroAnimCtrl.dispose();
    super.dispose();
  }

  // AKILLI KATILIM, YEDEK LİSTE, İTİBAR PUANI VE %60 ALTI ORGANİZATÖR ONAYI
  Future<void> _handleEventParticipation(String docId, JsonMap data, AppUser currentUser) async {
    final db = FirebaseFirestore.instance;
    final eventRef = db.collection('events').doc(docId);
    final userRef = db.collection('users').doc(currentUser.email);

    final email = currentUser.email;
    final joined = List<String>.from(data['joinedEmails'] ?? []);
    final waitlist = List<String>.from(data['waitlistEmails'] ?? []);
    final pending = List<String>.from(data['pendingEmails'] ?? []);
    int count = data['participants'] ?? 0;
    final int max = data['maxParticipants'] ?? 10;

    // 1. Zaten asıl listedeyse -> Son dakika katılım çekme (-15 İtibar Puanı + Yedekten otomatik yükseltme)
    if (joined.contains(email)) {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: const Color(0xFF162032),
          title: const Text('⚠️ Katılım İptali Uyarısı'),
          content: Text(
            'Etkinlikten katılımını çekersen İtibar Puanın 15 puan düşecek (${currentUser.trustScore} -> ${(currentUser.trustScore - 15).clamp(0, 100)}).\n'
            '%60 altına düşersen sonraki etkinliklerde organizatör onayına takılırsın. Emin misin?',
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Vazgeç')),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('İptal Et (-15 İtibar)'),
            ),
          ],
        ),
      );
      if (confirm != true) return;

      joined.remove(email);
      count = count > 0 ? count - 1 : 0;

      String promoMsg = 'Katılım iptal edildi (-15 İtibar Puanı).';
      if (waitlist.isNotEmpty && count < max) {
        final promotedEmail = waitlist.removeAt(0);
        joined.add(promotedEmail);
        count++;
        promoMsg = 'İptal edildi (-15 İtibar). Yedek sıradaki $promotedEmail otomatik kadroya alındı!';
      }

      await eventRef.update({
        'joinedEmails': joined,
        'waitlistEmails': waitlist,
        'participants': count,
      });
      await userRef.update({
        'trustScore': (currentUser.trustScore - 15).clamp(0, 100),
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(backgroundColor: const Color(0xFFEF4444), content: Text(promoMsg)),
        );
      }
      return;
    }

    // 2. Yedek listedeyse -> Ceza almadan yedekten çık
    if (waitlist.contains(email)) {
      waitlist.remove(email);
      await eventRef.update({'waitlistEmails': waitlist});
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Yedek listeden çıkıldı.')),
        );
      }
      return;
    }

    // 3. Organizatör onayında bekliyorsa -> İsteği geri çek
    if (pending.contains(email)) {
      pending.remove(email);
      await eventRef.update({'pendingEmails': pending});
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Onay isteği geri çekildi.')),
        );
      }
      return;
    }

    // 4. İtibar Puanı %60'ın altındaysa (ve organizatör kendisi değilse) -> Organizatör Onayına düşür
    if (currentUser.trustScore < 60 && data['organizerEmail'] != email) {
      pending.add(email);
      await eventRef.update({'pendingEmails': pending});
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: const Color(0xFFF59E0B),
            content: Text(
              'İtibar puanın %${currentUser.trustScore} (<%60) olduğu için isteğin organizatör onayına gönderildi!',
              style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            ),
          ),
        );
      }
      return;
    }

    // 5. Kontenjan doluysa -> Yedek Listeye (Waitlist) ekle
    if (count >= max) {
      waitlist.add(email);
      await eventRef.update({'waitlistEmails': waitlist});
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: const Color(0xFF6366F1),
            content: Text('Kontenjan dolu! Yedek listeye (${waitlist.length}. sıra) eklendin.'),
          ),
        );
      }
      return;
    }

    // 6. Normal ve Güvenilir Katılım
    joined.add(email);
    count++;
    await eventRef.update({
      'joinedEmails': joined,
      'participants': count,
    });
  }

  Future<void> _toggleFriend(String targetEmail, bool isAlreadyFriend) async {
    final userRef = FirebaseFirestore.instance.collection('users').doc(widget.userEmail);
    await userRef.update({
      'friends': isAlreadyFriend
          ? FieldValue.arrayRemove([targetEmail])
          : FieldValue.arrayUnion([targetEmail]),
    });
  }

  Future<void> _toggleMomentLike(String docId, List<String> likedBy) async {
    final ref = FirebaseFirestore.instance.collection('moments').doc(docId);
    final isLiked = likedBy.contains(widget.userEmail);
    await ref.update({
      'likedBy': isLiked
          ? FieldValue.arrayRemove([widget.userEmail])
          : FieldValue.arrayUnion([widget.userEmail]),
    });
  }

  Future<void> _deleteMoment(String docId) async {
    await FirebaseFirestore.instance.collection('moments').doc(docId).delete();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(backgroundColor: Color(0xFFEF4444), content: Text('Anı fotoğrafı silindi.')),
      );
    }
  }

  Future<void> _addMomentComment(String docId, String senderName, String commentText) async {
    if (commentText.trim().isEmpty) return;
    await FirebaseFirestore.instance.collection('moments').doc(docId).update({
      'comments': FieldValue.arrayUnion([
        {'sender': senderName, 'text': commentText.trim()}
      ]),
    });
  }

  void _openEditProfileDialog(AppUser currentUser) {
    final bioCtrl = TextEditingController(text: currentUser.bio);
    final deptCtrl = TextEditingController(text: currentUser.department);
    final photoCtrl = TextEditingController(text: currentUser.photoUrl);

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF162032),
          title: const Text('Profili & Fotoğrafı Düzenle'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Hazır Avatar Seç veya URL Gir:', style: TextStyle(fontSize: 12, color: Colors.white70)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _presetAvatars.map((url) {
                    final selected = photoCtrl.text == url;
                    return InkWell(
                      onTap: () => setDialogState(() => photoCtrl.text = url),
                      borderRadius: BorderRadius.circular(24),
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selected ? const Color(0xFFEC4899) : Colors.white24,
                            width: selected ? 2.5 : 1,
                          ),
                        ),
                        child: CircleAvatar(radius: 20, backgroundImage: NetworkImage(url)),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: photoCtrl,
                  decoration: const InputDecoration(labelText: 'Profil Fotoğrafı Linki (URL)', isDense: true),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: deptCtrl,
                  decoration: const InputDecoration(labelText: 'Bölüm / Ünvan', isDense: true),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: bioCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Biyografi (Instagram Tarzı)', isDense: true),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('İptal')),
            FilledButton(
              onPressed: () async {
                await FirebaseFirestore.instance.collection('users').doc(currentUser.email).update({
                  'photoUrl': photoCtrl.text.trim(),
                  'bio': bioCtrl.text.trim(),
                  'department': deptCtrl.text.trim(),
                });
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Kaydet'),
            ),
          ],
        ),
      ),
    );
  }

  void _openAddMomentDialog(AppUser currentUser, String activeCity) {
    final titleCtrl = TextEditingController(text: 'Kampüs Buluşması');
    final captionCtrl = TextEditingController();
    final imgCtrl = TextEditingController(text: _presetMomentPhotos[0]);

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF162032),
          title: const Text('📸 Buluşmadan Anı Paylaş'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Örnek Kare Seç veya Fotoğraf URL Yapıştır:', style: TextStyle(fontSize: 11, color: Colors.white70)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _presetMomentPhotos.map((url) {
                    final isSel = imgCtrl.text == url;
                    return InkWell(
                      onTap: () => setDialogState(() => imgCtrl.text = url),
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: 64,
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isSel ? const Color(0xFFEC4899) : Colors.white24,
                            width: isSel ? 2.5 : 1,
                          ),
                          image: DecorationImage(image: NetworkImage(url), fit: BoxFit.cover),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                TextField(controller: imgCtrl, decoration: const InputDecoration(labelText: 'Fotoğraf URL', isDense: true)),
                const SizedBox(height: 10),
                TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Etkinlik Adı', isDense: true)),
                const SizedBox(height: 10),
                TextField(controller: captionCtrl, maxLines: 2, decoration: const InputDecoration(labelText: 'Buluşma Notu / Açıklama', isDense: true)),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('İptal')),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: const Color(0xFFEC4899)),
              onPressed: () async {
                if (captionCtrl.text.trim().isEmpty) return;
                await FirebaseFirestore.instance.collection('moments').add({
                  'author': currentUser.name,
                  'authorEmail': currentUser.email,
                  'eventTitle': titleCtrl.text.trim(),
                  'city': activeCity,
                  'caption': captionCtrl.text.trim(),
                  'imageUrl': imgCtrl.text.trim(),
                  'likedBy': [currentUser.email],
                  'comments': [],
                  'createdAt': FieldValue.serverTimestamp(),
                });
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Paylaş'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<UserDocSnap>(
      stream: FirebaseFirestore.instance.collection('users').doc(widget.userEmail).snapshots(),
      builder: (context, userSnap) {
        if (!userSnap.hasData || !userSnap.data!.exists) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        final currentUser = AppUser.fromMap(userSnap.data!.data()!);
        final activeCity = _selectedCity ?? currentUser.city;

        return StreamBuilder<EventQuerySnap>(
          stream: FirebaseFirestore.instance.collection('events').snapshots(),
          builder: (context, eventSnap) {
            final docs = eventSnap.data?.docs ?? [];
            final joinedDocs = docs
                .where((d) => List<String>.from(d.data()['joinedEmails'] ?? []).contains(currentUser.email))
                .toList();
            final createdCount = docs.where((d) => d.data()['organizerEmail'] == currentUser.email).length;
            final xp = (joinedDocs.length * 30) +
                (createdCount * 20) +
                (currentUser.friends.length * 15) +
                currentUser.bonusXp;
            final trustColor = getTrustColor(currentUser.trustScore);

            return Scaffold(
              appBar: AppBar(
                backgroundColor: const Color(0xFF161D31),
                title: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFF6366F1), Color(0xFFEC4899)]),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.hub_rounded, size: 18, color: Colors.white),
                    ),
                    const SizedBox(width: 8),
                    const Text('Mini Meetup', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                  ],
                ),
                actions: [
                  // Şehir Seçici
                  Container(
                    margin: const EdgeInsets.only(right: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0B1120),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _cities.contains(activeCity) ? activeCity : 'İstanbul',
                        dropdownColor: const Color(0xFF162032),
                        icon: const Icon(Icons.keyboard_arrow_down, size: 15, color: Color(0xFF38BDF8)),
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white),
                        items: _cities.map((c) => DropdownMenuItem(value: c, child: Text('📍 $c'))).toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedCity = val);
                        },
                      ),
                    ),
                  ),
                  // İtibar Skoru Göstergesi
                  Container(
                    margin: const EdgeInsets.only(right: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    decoration: BoxDecoration(
                      color: trustColor.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: trustColor),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.shield_rounded, size: 13, color: trustColor),
                        const SizedBox(width: 3),
                        Text('%${currentUser.trustScore}',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: trustColor)),
                      ],
                    ),
                  ),
                  // XP Göstergesi
                  Container(
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFFF59E0B), Color(0xFFEF4444)]),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text('$xp XP', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.white)),
                  ),
                ],
              ),
              body: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: eventSnap.connectionState == ConnectionState.waiting
                      ? const Center(child: CircularProgressIndicator())
                      : _tabIndex == 0
                          ? _buildExplore(docs, currentUser, activeCity)
                          : _tabIndex == 1
                              ? _buildJoined(joinedDocs, currentUser)
                              : _tabIndex == 2
                                  ? _buildMomentsTab(currentUser, activeCity)
                                  : _buildProfile(currentUser, joinedDocs.length, xp),
                ),
              ),
              floatingActionButton: _tabIndex == 0
                  ? FloatingActionButton.extended(
                      backgroundColor: const Color(0xFFEC4899),
                      foregroundColor: Colors.white,
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CreateEventScreen(currentUser: currentUser, defaultCity: activeCity),
                        ),
                      ),
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Etkinlik Aç', style: TextStyle(fontWeight: FontWeight.bold)),
                    )
                  : _tabIndex == 2
                      ? FloatingActionButton.extended(
                          backgroundColor: const Color(0xFF6366F1),
                          foregroundColor: Colors.white,
                          onPressed: () => _openAddMomentDialog(currentUser, activeCity),
                          icon: const Icon(Icons.add_a_photo_rounded),
                          label: const Text('Anı Paylaş', style: TextStyle(fontWeight: FontWeight.bold)),
                        )
                      : null,
              bottomNavigationBar: NavigationBar(
                selectedIndex: _tabIndex,
                backgroundColor: const Color(0xFF162032),
                onDestinationSelected: (i) => setState(() => _tabIndex = i),
                destinations: const [
                  NavigationDestination(icon: Icon(Icons.explore_rounded), label: 'Keşfet'),
                  NavigationDestination(icon: Icon(Icons.event_available_rounded), label: 'Katıldıklarım'),
                  NavigationDestination(icon: Icon(Icons.photo_library_rounded), label: 'Anılar'),
                  NavigationDestination(icon: Icon(Icons.person_rounded), label: 'Profilim'),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildMomentsTab(AppUser currentUser, String activeCity) {
    return StreamBuilder<MomentQuerySnap>(
      stream: FirebaseFirestore.instance.collection('moments').snapshots(),
      builder: (context, snap) {
        final moments = snap.data?.docs ?? [];
        if (moments.isEmpty) {
          return const Center(child: Text('Henüz paylaşılan buluşma fotoğrafı yok.'));
        }
        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 84),
          itemCount: moments.length,
          itemBuilder: (_, i) {
            final doc = moments[i];
            final m = doc.data();
            final likedBy = List<String>.from(m['likedBy'] ?? []);
            final comments = List<JsonMap>.from(m['comments'] ?? []);
            final isLiked = likedBy.contains(currentUser.email);
            final imgUrl = (m['imageUrl'] ?? '').toString();
            final isOwner = (m['authorEmail'] == currentUser.email) || (m['author'] == currentUser.name);

            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF162032),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: Colors.white12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF7C3AED),
                      child: Text((m['author'] ?? 'M')[0].toUpperCase(),
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                    title: Text(m['author'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    subtitle: Text('${m['eventTitle']} • 📍 ${m['city'] ?? 'İstanbul'}',
                        style: const TextStyle(fontSize: 11, color: Color(0xFF38BDF8))),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                              color: isLiked ? const Color(0xFFEC4899) : Colors.grey),
                          onPressed: () => _toggleMomentLike(doc.id, likedBy),
                        ),
                        if (isOwner)
                          IconButton(
                            tooltip: 'Fotoğrafı Sil',
                            icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 21),
                            onPressed: () => _deleteMoment(doc.id),
                          ),
                      ],
                    ),
                  ),
                  if (imgUrl.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.network(
                          imgUrl,
                          height: 195,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            height: 140,
                            color: const Color(0xFF0B1120),
                            child: const Center(child: Icon(Icons.photo, size: 40, color: Colors.white24)),
                          ),
                        ),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(m['caption'] ?? '', style: const TextStyle(fontSize: 13)),
                        const SizedBox(height: 6),
                        Text('❤️ ${likedBy.length} beğeni • 💬 ${comments.length} yorum',
                            style: TextStyle(fontSize: 11, color: Colors.grey.shade400)),
                        if (comments.isNotEmpty) ...[
                          const Divider(height: 16, color: Colors.white12),
                          ...comments.map((c) => Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: RichText(
                                  text: TextSpan(
                                    style: const TextStyle(fontSize: 12, color: Colors.white),
                                    children: [
                                      TextSpan(
                                          text: '${c['sender']}: ',
                                          style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF38BDF8))),
                                      TextSpan(text: c['text'] ?? ''),
                                    ],
                                  ),
                                ),
                              )),
                        ],
                        const SizedBox(height: 8),
                        _MomentCommentInput(
                          onSend: (txt) => _addMomentComment(doc.id, currentUser.name, txt),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildExplore(List<EventQueryDoc> docs, AppUser currentUser, String activeCity) {
    final filtered = docs.where((doc) {
      final d = doc.data();
      final cityOk = (d['city'] ?? 'İstanbul') == activeCity;
      final joinedList = List<String>.from(d['joinedEmails'] ?? []);

      final bool catOk;
      if (_selectedCategory == 'Tümü') {
        catOk = true;
      } else if (_selectedCategory == 'Arkadaşlarım') {
        catOk = joinedList.any((e) => currentUser.friends.contains(e)) ||
            currentUser.friends.contains(d['organizerEmail']);
      } else {
        catOk = d['category'] == _selectedCategory;
      }

      final q = _searchQuery.toLowerCase();
      final textOk = (d['title'] ?? '').toString().toLowerCase().contains(q) ||
          (d['location'] ?? '').toString().toLowerCase().contains(q) ||
          (d['district'] ?? '').toString().toLowerCase().contains(q);
      return cityOk && catOk && textOk;
    }).toList();

    return Column(
      children: [
        if (currentUser.trustScore < 60)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.redAccent.withOpacity(0.18),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.redAccent),
            ),
            child: Text(
              '⚠️ İtibar puanın %${currentUser.trustScore} (<%60). Etkinlik katılımların organizatör onayına tabidir. Mekan Check-In yaparak puanını yükseltebilirsin.',
              style: const TextStyle(fontSize: 11, color: Colors.amberAccent),
            ),
          ),
        Container(
          margin: const EdgeInsets.fromLTRB(16, 10, 16, 6),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF4F46E5), Color(0xFF9333EA), Color(0xFFEC4899)]),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Selam, ${currentUser.name} ⚡',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 2),
                    Text('$activeCity genelinde ${filtered.length} aktif buluşma',
                        style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 12)),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(12)),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: 'Liste Görünümü',
                      icon: Icon(Icons.view_agenda_rounded,
                          color: !_isMapView ? Colors.amberAccent : Colors.white70, size: 20),
                      onPressed: () => setState(() => _isMapView = false),
                    ),
                    IconButton(
                      tooltip: 'Şehir Haritası',
                      icon: Icon(Icons.map_rounded,
                          color: _isMapView ? Colors.amberAccent : Colors.white70, size: 20),
                      onPressed: () => setState(() => _isMapView = true),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: TextField(
            onChanged: (v) => setState(() => _searchQuery = v),
            decoration: InputDecoration(
              hintText: '$activeCity içinde etkinlik veya ilçe ara...',
              prefixIcon: const Icon(Icons.search, color: Color(0xFFA78BFA)),
              filled: true,
              fillColor: const Color(0xFF162032),
              isDense: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
            ),
          ),
        ),
        SizedBox(
          height: 40,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final c = _categories[i];
              final sel = c == _selectedCategory;
              return ChoiceChip(
                label: Text(c, style: TextStyle(fontWeight: sel ? FontWeight.bold : FontWeight.normal)),
                selected: sel,
                selectedColor: getCategoryColor(c),
                backgroundColor: const Color(0xFF162032),
                onSelected: (_) => setState(() => _selectedCategory = c),
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        Expanded(
          child: filtered.isEmpty
              ? Center(
                  child: Text(
                    '$activeCity için bu filtrede etkinlik bulunamadı.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.grey),
                  ),
                )
              : _isMapView
                  ? _buildRadarMapView(filtered, currentUser, activeCity)
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 84),
                      itemCount: filtered.length,
                      itemBuilder: (_, i) => _eventCard(filtered[i].id, filtered[i].data(), currentUser),
                    ),
        ),
      ],
    );
  }

  Widget _buildRadarMapView(List<EventQueryDoc> filtered, AppUser currentUser, String activeCity) {
    final safeIdx = _selectedMapIndex.clamp(0, filtered.length - 1);
    final selectedDoc = filtered[safeIdx];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
      child: Column(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                final h = constraints.maxHeight;
                return Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: const Color(0xFF6366F1).withOpacity(0.4)),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Stack(
                      children: [
                        CustomPaint(size: Size(w, h), painter: _RadarMapPainter()),
                        Positioned(
                          left: 12,
                          top: 10,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(10)),
                            child: Text('🗺️ $activeCity Canlı Buluşma Haritası',
                                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white)),
                          ),
                        ),
                        Positioned(
                          left: w * 0.48 - 16,
                          top: h * 0.48 - 16,
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF38BDF8),
                                  shape: BoxShape.circle,
                                  boxShadow: [BoxShadow(color: const Color(0xFF38BDF8).withOpacity(0.6), blurRadius: 12)],
                                ),
                                child: const Icon(Icons.my_location, size: 15, color: Colors.black),
                              ),
                              const Text('Merkez', style: TextStyle(fontSize: 9, color: Color(0xFF38BDF8), fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        ...List.generate(filtered.length, (i) {
                          final d = filtered[i].data();
                          final cat = d['category'] ?? 'Yazılım';
                          final col = getCategoryColor(cat);
                          final double mx = (d['mapX'] is num) ? (d['mapX'] as num).toDouble() : (0.2 + (i * 0.2) % 0.6);
                          final double my = (d['mapY'] is num) ? (d['mapY'] as num).toDouble() : (0.25 + (i * 0.18) % 0.5);
                          final isSel = i == safeIdx;

                          return Positioned(
                            left: (w * mx - 24).clamp(8.0, w - 80),
                            top: (h * my - 24).clamp(28.0, h - 55),
                            child: GestureDetector(
                              onTap: () => setState(() => _selectedMapIndex = i),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                                decoration: BoxDecoration(
                                  color: isSel ? col : const Color(0xFF1E293B),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: isSel ? Colors.white : col, width: isSel ? 2 : 1.2),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(getCategoryIcon(cat), size: 13, color: Colors.white),
                                    const SizedBox(width: 4),
                                    Text(d['district'] ?? '', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          _eventCard(selectedDoc.id, selectedDoc.data(), currentUser),
        ],
      ),
    );
  }

  Widget _buildJoined(List<EventQueryDoc> joinedList, AppUser currentUser) {
    if (joinedList.isEmpty) {
      return const Center(child: Text('Henüz katıldığın etkinlik yok.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: joinedList.length,
      itemBuilder: (_, i) => _eventCard(joinedList[i].id, joinedList[i].data(), currentUser),
    );
  }

  Widget _buildProfile(AppUser currentUser, int joinedCount, int xp) {
    final int level = xp >= 120 ? 3 : xp >= 60 ? 2 : 1;
    final nextLevelXp = level == 1 ? 60 : level == 2 ? 120 : 200;
    final levelTitle = level == 3
        ? 'Seviye 3 • Kozmik Lider 👑'
        : level == 2
            ? 'Seviye 2 • Nitro Organizatör ⚡'
            : 'Seviye 1 • Yeni Kaşif 🚀';
    final xpProgress = (xp / nextLevelXp).clamp(0.0, 1.0);
    final trustCol = getTrustColor(currentUser.trustScore);

    final List<Color> cardGradient = level == 3
        ? [const Color(0xFF311042), const Color(0xFF701A75), const Color(0xFF1E1B4B)]
        : level == 2
            ? [const Color(0xFF451A03), const Color(0xFF78350F), const Color(0xFF1E1B4B)]
            : [const Color(0xFF1E1B4B), const Color(0xFF4C1D95)];

    final Color borderGlow = level == 3
        ? const Color(0xFFEC4899)
        : level == 2
            ? const Color(0xFFF59E0B)
            : const Color(0xFF7C3AED);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: cardGradient),
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: borderGlow, width: level >= 2 ? 2.0 : 1.3),
              boxShadow: [
                BoxShadow(color: borderGlow.withOpacity(level >= 2 ? 0.38 : 0.18), blurRadius: 20),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _buildDiscordNitroAvatar(currentUser, level),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _instaStat('$joinedCount', 'Etkinlik'),
                          _instaStat('${currentUser.friends.length}', 'Arkadaş'),
                          _instaStat('%${currentUser.trustScore}', 'İtibar', color: trustCol),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Text(currentUser.name, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                    if (level >= 2) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: level == 3
                                ? [const Color(0xFFEC4899), const Color(0xFF8B5CF6)]
                                : [const Color(0xFFF59E0B), const Color(0xFFEF4444)],
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          level == 3 ? '👑 KOZMİK' : '⚡ NITRO',
                          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text('${currentUser.department} • 📍 ${currentUser.city}',
                    style: const TextStyle(color: Colors.amberAccent, fontSize: 12, fontWeight: FontWeight.w500)),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(12)),
                  child: Text(currentUser.bio, style: const TextStyle(fontSize: 13, height: 1.35)),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 36,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white30),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () => _openEditProfileDialog(currentUser),
                    icon: const Icon(Icons.photo_camera_outlined, size: 15),
                    label: const Text('Fotoğraf & Biyografiyi Düzenle', style: TextStyle(fontSize: 12)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // İTİBAR & XP BİLGİ KARTI
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF162032),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: trustCol.withOpacity(0.45)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(levelTitle, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: borderGlow)),
                    Text('$xp / $nextLevelXp XP', style: const TextStyle(fontSize: 12, color: Colors.white70)),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: xpProgress,
                    minHeight: 7,
                    color: borderGlow,
                    backgroundColor: Colors.white12,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '🛡️ Güven & İtibar Sistemi (%${currentUser.trustScore}): Son dakika katılım çekmek -15 puan düşürür. %60 altına düşenler etkinliklere ancak organizatör onayıyla girebilir!',
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade300),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text('👥 Kişileri Keşfet & Arkadaş Ekle', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          StreamBuilder<UserQuerySnap>(
            stream: FirebaseFirestore.instance.collection('users').snapshots(),
            builder: (context, allUsersSnap) {
              final allUsers = allUsersSnap.data?.docs ?? [];
              final otherUsers = allUsers.where((d) => d.id != currentUser.email).toList();

              return Column(
                children: otherUsers.map((doc) {
                  final u = AppUser.fromMap(doc.data());
                  final isFriend = currentUser.friends.contains(u.email);
                  final uTrustCol = getTrustColor(u.trustScore);
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF162032),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 21,
                          backgroundColor: getCategoryColor(u.interest),
                          backgroundImage: u.photoUrl.isNotEmpty ? NetworkImage(u.photoUrl) : null,
                          child: u.photoUrl.isEmpty
                              ? Text(u.name[0].toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white))
                              : null,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text('${u.name} • ${u.city}',
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                  ),
                                  const SizedBox(width: 6),
                                  Text('🛡️%${u.trustScore}',
                                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: uTrustCol)),
                                ],
                              ),
                              Text(u.bio, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11, color: Colors.grey.shade400)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: isFriend ? const Color(0xFF10B981) : const Color(0xFF6366F1),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                          ),
                          onPressed: () => _toggleFriend(u.email, isFriend),
                          child: Text(isFriend ? 'Arkadaşsınız ✓' : '+ Ekle', style: const TextStyle(fontSize: 11)),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: OutlinedButton.icon(
              onPressed: () => Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (_) => false,
              ),
              icon: const Icon(Icons.logout, color: Colors.redAccent),
              label: const Text('Hesaptan Çıkış Yap', style: TextStyle(color: Colors.redAccent)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscordNitroAvatar(AppUser user, int level) {
    final List<Color> ringColors = level == 3
        ? [const Color(0xFFEC4899), const Color(0xFFF59E0B), const Color(0xFF10B981), const Color(0xFF38BDF8), const Color(0xFFEC4899)]
        : level == 2
            ? [const Color(0xFFF59E0B), const Color(0xFFEF4444), const Color(0xFFFBBF24), const Color(0xFFF59E0B)]
            : [const Color(0xFF6366F1), const Color(0xFFA855F7), const Color(0xFF6366F1)];

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        AnimatedBuilder(
          animation: _nitroAnimCtrl,
          builder: (_, __) => Transform.rotate(
            angle: level >= 2 ? _nitroAnimCtrl.value * 2 * math.pi : 0,
            child: Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: SweepGradient(colors: ringColors),
                boxShadow: [
                  BoxShadow(
                    color: ringColors.first.withOpacity(level >= 2 ? 0.65 : 0.3),
                    blurRadius: level >= 2 ? 16 : 8,
                  ),
                ],
              ),
            ),
          ),
        ),
        CircleAvatar(
          radius: 33,
          backgroundColor: const Color(0xFF0B1120),
          child: CircleAvatar(
            radius: 30,
            backgroundColor: const Color(0xFF312E81),
            backgroundImage: user.photoUrl.isNotEmpty ? NetworkImage(user.photoUrl) : null,
            child: user.photoUrl.isEmpty
                ? Text(user.name[0].toUpperCase(), style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white))
                : null,
          ),
        ),
        if (level >= 2)
          Positioned(
            top: -8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: level == 3 ? const Color(0xFFEC4899) : const Color(0xFFF59E0B),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFF0B1120), width: 1.5),
              ),
              child: Text(level == 3 ? '👑' : '⚡', style: const TextStyle(fontSize: 11)),
            ),
          ),
      ],
    );
  }

  Widget _instaStat(String val, String label, {Color color = Colors.white}) {
    return Column(
      children: [
        Text(val, style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: TextStyle(fontSize: 11, color: Colors.grey.shade300)),
      ],
    );
  }

  Widget _eventCard(String docId, JsonMap data, AppUser currentUser) {
    final cat = data['category'] ?? 'Yazılım';
    final color = getCategoryColor(cat);
    final grad = getCategoryGradient(cat);
    final joinedEmails = List<String>.from(data['joinedEmails'] ?? []);
    final waitlistEmails = List<String>.from(data['waitlistEmails'] ?? []);
    final pendingEmails = List<String>.from(data['pendingEmails'] ?? []);

    final isJoined = joinedEmails.contains(currentUser.email);
    final isWaitlisted = waitlistEmails.contains(currentUser.email);
    final isPending = pendingEmails.contains(currentUser.email);
    final isOrganizer = data['organizerEmail'] == currentUser.email;

    final isRec = cat == currentUser.interest;
    final int p = data['participants'] ?? 0;
    final int max = data['maxParticipants'] ?? 10;
    final dist = data['distance'] ?? '1.0 km';
    final cost = data['cost'] ?? 'Ücretsiz';
    final ratio = (p / max).clamp(0.0, 1.0);
    final friendCountInEvent = joinedEmails.where((e) => currentUser.friends.contains(e)).length;

    String btnText = 'Katıl';
    Color btnColor = color;
    if (isJoined) {
      btnText = 'Katıldın ✓';
      btnColor = const Color(0xFF10B981);
    } else if (isPending) {
      btnText = 'Onay Bekliyor ⏳';
      btnColor = const Color(0xFFF59E0B);
    } else if (isWaitlisted) {
      btnText = 'Yedekte (${waitlistEmails.indexOf(currentUser.email) + 1}.)';
      btnColor = const Color(0xFF6366F1);
    } else if (currentUser.trustScore < 60 && !isOrganizer) {
      btnText = 'Onay İste 🔒';
      btnColor = const Color(0xFFF59E0B);
    } else if (p >= max) {
      btnText = 'Yedek Sıraya Gir';
      btnColor = const Color(0xFF475569);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF162032),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.45), width: 1.2),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => EventDetailScreen(docId: docId, currentUser: currentUser)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: grad),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(19)),
              ),
              child: Row(
                children: [
                  Icon(getCategoryIcon(cat), size: 15, color: Colors.white),
                  const SizedBox(width: 6),
                  Text(cat, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                  if (isRec) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: Colors.black38, borderRadius: BorderRadius.circular(8)),
                      child: const Text('★ Sana Uygun', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.amberAccent)),
                    ),
                  ],
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(color: Colors.black38, borderRadius: BorderRadius.circular(10)),
                    child: Text('💰 $cost', style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(color: Colors.black38, borderRadius: BorderRadius.circular(10)),
                    child: Text(dist, style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(data['title'] ?? '',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                      ),
                      if (isOrganizer && pendingEmails.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                          decoration: BoxDecoration(color: Colors.amberAccent, borderRadius: BorderRadius.circular(8)),
                          child: Text('🔔 ${pendingEmails.length} Onay',
                              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(Icons.location_on_rounded, size: 15, color: color),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text('${data['location']} (${data['district']}) • ${data['date']}',
                            style: TextStyle(color: Colors.grey.shade300, fontSize: 12)),
                      ),
                    ],
                  ),
                  if (friendCountInEvent > 0) ...[
                    const SizedBox(height: 6),
                    Text('👥 $friendCountInEvent arkadaşın bu etkinliğe katılıyor!',
                        style: const TextStyle(color: Color(0xFF38BDF8), fontSize: 11, fontWeight: FontWeight.w600)),
                  ],
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(value: ratio, minHeight: 6, color: color, backgroundColor: Colors.white12),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        waitlistEmails.isNotEmpty ? '$p/$max (+${waitlistEmails.length} Yedek)' : '$p/$max Kişi',
                        style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _buildAvatarStack(joinedEmails),
                      const Spacer(),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: btnColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                        ),
                        onPressed: () => _handleEventParticipation(docId, data, currentUser),
                        child: Text(btnText, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatarStack(List<String> emails) {
    if (emails.isEmpty) {
      return Text('İlk katılan sen ol!', style: TextStyle(color: Colors.grey.shade400, fontSize: 11));
    }
    final shown = emails.take(4).toList();
    final avatarColors = [const Color(0xFF6366F1), const Color(0xFFEC4899), const Color(0xFF10B981), const Color(0xFFF59E0B)];

    return Row(
      children: [
        SizedBox(
          width: shown.length * 18.0 + 12,
          height: 26,
          child: Stack(
            children: List.generate(shown.length, (idx) {
              final letter = shown[idx].isNotEmpty ? shown[idx][0].toUpperCase() : '?';
              return Positioned(
                left: idx * 17.0,
                child: CircleAvatar(
                  radius: 13,
                  backgroundColor: const Color(0xFF162032),
                  child: CircleAvatar(
                    radius: 11,
                    backgroundColor: avatarColors[idx % avatarColors.length],
                    child: Text(letter, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(width: 4),
        Text('katılıyor', style: TextStyle(color: Colors.grey.shade400, fontSize: 11)),
      ],
    );
  }
}

class _MomentCommentInput extends StatefulWidget {
  final Future<void> Function(String) onSend;
  const _MomentCommentInput({required this.onSend});

  @override
  State<_MomentCommentInput> createState() => _MomentCommentInputState();
}

class _MomentCommentInputState extends State<_MomentCommentInput> {
  final _ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _ctrl,
            style: const TextStyle(fontSize: 12),
            decoration: InputDecoration(
              hintText: 'Fotoğrafa yorum yaz...',
              isDense: true,
              filled: true,
              fillColor: const Color(0xFF0B1120),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
            ),
          ),
        ),
        const SizedBox(width: 6),
        IconButton(
          icon: const Icon(Icons.send_rounded, size: 18, color: Color(0xFF38BDF8)),
          onPressed: () async {
            final t = _ctrl.text;
            _ctrl.clear();
            await widget.onSend(t);
          },
        ),
      ],
    );
  }
}

class _RadarMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = const Color(0xFF334155).withOpacity(0.35)
      ..strokeWidth = 1;

    for (double x = 0; x < size.width; x += 32) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 32) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final center = Offset(size.width * 0.48, size.height * 0.48);
    final circlePaint = Paint()
      ..color = const Color(0xFF6366F1).withOpacity(0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    for (final r in [55.0, 110.0, 165.0]) {
      canvas.drawCircle(center, r, circlePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 4. ETKİNLİK DETAY + ORGANİZATÖR ONAY PANELİ + MEKAN CHECK-IN + CANLI ANKET & SOHBET
class EventDetailScreen extends StatefulWidget {
  final String docId;
  final AppUser currentUser;
  const EventDetailScreen({super.key, required this.docId, required this.currentUser});

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  final _msgCtrl = TextEditingController();
  final _pollOptions = ['Tam Vaktinde Oradayım', '10 Dk Gecikebilirim'];

  Future<void> _sendMsg() async {
    if (_msgCtrl.text.trim().isEmpty) return;
    final now = TimeOfDay.now();
    final t = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    final txt = _msgCtrl.text.trim();
    _msgCtrl.clear();

    await FirebaseFirestore.instance.collection('events').doc(widget.docId).update({
      'messages': FieldValue.arrayUnion([
        {'sender': widget.currentUser.name, 'text': txt, 'time': t}
      ]),
    });
  }

  Future<void> _votePoll(int optionIndex) async {
    final safeKey = widget.currentUser.email.replaceAll('.', '_');
    await FirebaseFirestore.instance.collection('events').doc(widget.docId).update({
      'pollVotes.$safeKey': optionIndex,
    });
  }

  Future<void> _checkInVenue(List<String> checkedIn) async {
    if (checkedIn.contains(widget.currentUser.name)) return;
    await FirebaseFirestore.instance.collection('events').doc(widget.docId).update({
      'checkedInNames': FieldValue.arrayUnion([widget.currentUser.name]),
    });
    await FirebaseFirestore.instance.collection('users').doc(widget.currentUser.email).update({
      'bonusXp': FieldValue.increment(20),
      'trustScore': (widget.currentUser.trustScore + 5).clamp(0, 100),
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Color(0xFF10B981),
          content: Text('📍 Mekan Check-In tamamlandı! +20 XP ve +5 İtibar Puanı kazandın.'),
        ),
      );
    }
  }

  Future<void> _approvePendingUser(String targetEmail, JsonMap eventData) async {
    final pending = List<String>.from(eventData['pendingEmails'] ?? []);
    final joined = List<String>.from(eventData['joinedEmails'] ?? []);
    final waitlist = List<String>.from(eventData['waitlistEmails'] ?? []);
    int count = eventData['participants'] ?? 0;
    final int max = eventData['maxParticipants'] ?? 10;

    pending.remove(targetEmail);
    if (count < max) {
      joined.add(targetEmail);
      count++;
    } else {
      waitlist.add(targetEmail);
    }

    await FirebaseFirestore.instance.collection('events').doc(widget.docId).update({
      'pendingEmails': pending,
      'joinedEmails': joined,
      'waitlistEmails': waitlist,
      'participants': count,
    });
  }

  Future<void> _rejectPendingUser(String targetEmail) async {
    await FirebaseFirestore.instance.collection('events').doc(widget.docId).update({
      'pendingEmails': FieldValue.arrayRemove([targetEmail]),
    });
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<EventDocSnap>(
      stream: FirebaseFirestore.instance.collection('events').doc(widget.docId).snapshots(),
      builder: (context, snap) {
        if (!snap.hasData || !snap.data!.exists) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        final d = snap.data!.data()!;
        final color = getCategoryColor(d['category'] ?? 'Yazılım');
        final messages = List<JsonMap>.from(d['messages'] ?? []);
        final pollVotes = JsonMap.from(d['pollVotes'] ?? {});
        final checkedIn = List<String>.from(d['checkedInNames'] ?? []);
        final pendingEmails = List<String>.from(d['pendingEmails'] ?? []);
        final waitlistEmails = List<String>.from(d['waitlistEmails'] ?? []);

        final mySafeKey = widget.currentUser.email.replaceAll('.', '_');
        final myVote = pollVotes[mySafeKey];
        final totalVotes = pollVotes.length;
        final isCheckedIn = checkedIn.contains(widget.currentUser.name);
        final isOrganizer = d['organizerEmail'] == widget.currentUser.email;

        return Scaffold(
          appBar: AppBar(
            backgroundColor: color,
            foregroundColor: Colors.white,
            title: Text(d['title'] ?? 'Etkinlik Detayı'),
            actions: [
              if (isOrganizer)
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () async {
                    await FirebaseFirestore.instance.collection('events').doc(widget.docId).delete();
                    if (context.mounted) Navigator.pop(context);
                  },
                ),
            ],
          ),
          body: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 480),
              padding: const EdgeInsets.all(14),
              child: ListView(
                children: [
                  // Üst Bilgi + Maliyet + Mekan Check-In
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: const Color(0xFF162032), borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text('${d['location']} (${d['district']} / ${d['city'] ?? 'İstanbul'}) • ${d['date']}',
                                  style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
                            ),
                            Chip(
                              backgroundColor: Colors.black38,
                              label: Text('💰 ${d['cost'] ?? 'Ücretsiz'}', style: const TextStyle(fontSize: 11)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(d['description'] ?? '', style: const TextStyle(fontSize: 13)),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                checkedIn.isEmpty
                                    ? 'Henüz mekana varan olmadı'
                                    : '✓ Mekanda Olanlar: ${checkedIn.join(", ")}',
                                style: const TextStyle(fontSize: 11, color: Color(0xFF10B981), fontWeight: FontWeight.w600),
                              ),
                            ),
                            FilledButton.icon(
                              style: FilledButton.styleFrom(
                                backgroundColor: isCheckedIn ? const Color(0xFF10B981) : const Color(0xFF334155),
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                              ),
                              onPressed: isCheckedIn ? null : () => _checkInVenue(checkedIn),
                              icon: const Icon(Icons.where_to_vote_rounded, size: 15),
                              label: Text(isCheckedIn ? 'Vardın ✓' : 'Check-In (+20 XP)', style: const TextStyle(fontSize: 11)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // ORGANİZATÖR ONAY PANELİ (%60 ALTI İTİBARLI KULLANICILAR İÇİN)
                  if (isOrganizer && pendingEmails.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.amber.withOpacity(0.14),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.amberAccent),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('🛡️ Organizatör Onayı Bekleyenler (İtibar <%60)',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.amberAccent)),
                          const SizedBox(height: 8),
                          ...pendingEmails.map((pEmail) => Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(pEmail, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                                    ),
                                    IconButton(
                                      tooltip: 'Onayla',
                                      icon: const Icon(Icons.check_circle, color: Color(0xFF10B981)),
                                      onPressed: () => _approvePendingUser(pEmail, d),
                                    ),
                                    IconButton(
                                      tooltip: 'Reddet',
                                      icon: const Icon(Icons.cancel, color: Colors.redAccent),
                                      onPressed: () => _rejectPendingUser(pEmail),
                                    ),
                                  ],
                                ),
                              )),
                        ],
                      ),
                    ),
                  ],
                  if (waitlistEmails.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: const Color(0xFF1E1B4B), borderRadius: BorderRadius.circular(12)),
                      child: Text('⏳ Yedek Sırası (${waitlistEmails.length} Kişi): ${waitlistEmails.join(" -> ")}',
                          style: const TextStyle(fontSize: 11, color: Color(0xFFA5B4FC))),
                    ),
                  ],
                  const SizedBox(height: 10),
                  // Katılım Durumu Oylaması
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF162032),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: color.withOpacity(0.35)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('⏱️ Katılım Durumu Oylaması', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            Text('$totalVotes Oy', style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ...List.generate(_pollOptions.length, (idx) {
                          final count = pollVotes.values.where((v) => v == idx).length;
                          final pct = totalVotes == 0 ? 0.0 : count / totalVotes;
                          final isMine = myVote == idx;
                          return GestureDetector(
                            onTap: () => _votePoll(idx),
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 6),
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                color: isMine ? color.withOpacity(0.25) : const Color(0xFF0B1120),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: isMine ? color : Colors.transparent),
                              ),
                              child: Row(
                                children: [
                                  Icon(isMine ? Icons.radio_button_checked : Icons.radio_button_off, size: 15, color: color),
                                  const SizedBox(width: 8),
                                  Expanded(child: Text(_pollOptions[idx], style: const TextStyle(fontSize: 12))),
                                  Text('%${(pct * 100).round()}', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: color)),
                                ],
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text('💬 Canlı Sohbet', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 6),
                  Container(
                    height: 210,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: const Color(0xFF162032), borderRadius: BorderRadius.circular(16)),
                    child: messages.isEmpty
                        ? const Center(child: Text('Henüz mesaj yok. İlk mesajı sen yaz!', style: TextStyle(color: Colors.grey)))
                        : ListView.builder(
                            itemCount: messages.length,
                            itemBuilder: (_, i) => Container(
                              margin: const EdgeInsets.only(bottom: 6),
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(color: color.withOpacity(0.14), borderRadius: BorderRadius.circular(10)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('${messages[i]['sender']} • ${messages[i]['time']}',
                                      style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 2),
                                  Text(messages[i]['text'] ?? '', style: const TextStyle(fontSize: 13)),
                                ],
                              ),
                            ),
                          ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _msgCtrl,
                          decoration: InputDecoration(
                            hintText: 'Mesaj yaz...',
                            filled: true,
                            fillColor: const Color(0xFF162032),
                            isDense: true,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.filled(
                        style: IconButton.styleFrom(backgroundColor: color),
                        onPressed: _sendMsg,
                        icon: const Icon(Icons.send, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class CreateEventScreen extends StatefulWidget {
  final AppUser currentUser;
  final String defaultCity;
  const CreateEventScreen({super.key, required this.currentUser, required this.defaultCity});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  final _titleCtrl = TextEditingController();
  final _locCtrl = TextEditingController();
  final _distCtrl = TextEditingController();
  final _costCtrl = TextEditingController(text: 'Ücretsiz');
  final _dateCtrl = TextEditingController(text: '15 Aralık 2026 • 17:00');
  final _descCtrl = TextEditingController();
  String _cat = 'Yazılım';
  late String _city;
  int _quota = 12;

  @override
  void initState() {
    super.initState();
    _city = widget.defaultCity;
    _distCtrl.text = _city == 'Ankara' ? 'Çankaya' : 'Sultangazi';
  }

  @override
  Widget build(BuildContext context) {
    final color = getCategoryColor(_cat);
    final rand = math.Random();
    return Scaffold(
      appBar: AppBar(backgroundColor: color, foregroundColor: Colors.white, title: const Text('Yeni Etkinlik Oluştur')),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 480),
          padding: const EdgeInsets.all(20),
          child: ListView(
            children: [
              TextField(controller: _titleCtrl, decoration: const InputDecoration(labelText: 'Etkinlik Başlığı', filled: true)),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _cat,
                decoration: const InputDecoration(labelText: 'Kategori', filled: true),
                items: ['Yazılım', 'Spor', 'Kahve & Sohbet', 'Oyun']
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => _cat = v!),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _city,
                decoration: const InputDecoration(labelText: 'Şehir', filled: true),
                items: ['İstanbul', 'Ankara', 'İzmir', 'Bursa', 'Antalya']
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => _city = v!),
              ),
              const SizedBox(height: 12),
              TextField(controller: _locCtrl, decoration: const InputDecoration(labelText: 'Mekan', filled: true)),
              const SizedBox(height: 12),
              TextField(controller: _distCtrl, decoration: const InputDecoration(labelText: 'İlçe', filled: true)),
              const SizedBox(height: 12),
              TextField(controller: _costCtrl, decoration: const InputDecoration(labelText: 'Kişi Başı Maliyet (Örn: Ücretsiz veya 150 ₺)', filled: true)),
              const SizedBox(height: 12),
              TextField(controller: _dateCtrl, decoration: const InputDecoration(labelText: 'Tarih ve Saat', filled: true)),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Text('Kontenjan: '),
                  Expanded(
                    child: Slider(
                      value: _quota.toDouble(),
                      min: 4,
                      max: 30,
                      divisions: 26,
                      activeColor: color,
                      onChanged: (v) => setState(() => _quota = v.toInt()),
                    ),
                  ),
                  Text('$_quota Kişi', style: TextStyle(color: color, fontWeight: FontWeight.bold)),
                ],
              ),
              TextField(controller: _descCtrl, maxLines: 2, decoration: const InputDecoration(labelText: 'Açıklama', filled: true)),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => setState(() {
                    _descCtrl.text = '$_city / ${_distCtrl.text} konumundaki ${_locCtrl.text} mekanında $_cat buluşması. Kontenjan $_quota kişi.';
                  }),
                  child: const Text('Akıllı Açıklama Öner'),
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                height: 48,
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: color),
                  onPressed: () async {
                    if (_titleCtrl.text.trim().isEmpty) return;
                    await FirebaseFirestore.instance.collection('events').add({
                      'title': _titleCtrl.text.trim(),
                      'category': _cat,
                      'city': _city,
                      'location': _locCtrl.text.trim().isEmpty ? 'Merkez Kafe' : _locCtrl.text.trim(),
                      'district': _distCtrl.text.trim(),
                      'cost': _costCtrl.text.trim().isEmpty ? 'Ücretsiz' : _costCtrl.text.trim(),
                      'distance': '${(0.4 + rand.nextDouble() * 2.5).toStringAsFixed(1)} km',
                      'mapX': 0.2 + rand.nextDouble() * 0.6,
                      'mapY': 0.2 + rand.nextDouble() * 0.6,
                      'date': _dateCtrl.text.trim(),
                      'description': _descCtrl.text.trim(),
                      'organizer': widget.currentUser.name,
                      'organizerEmail': widget.currentUser.email,
                      'participants': 1,
                      'maxParticipants': _quota,
                      'joinedEmails': [widget.currentUser.email],
                      'waitlistEmails': [],
                      'pendingEmails': [],
                      'checkedInNames': [],
                      'pollVotes': {widget.currentUser.email.replaceAll('.', '_'): 0},
                      'messages': [],
                      'createdAt': FieldValue.serverTimestamp(),
                    });
                    if (context.mounted) Navigator.pop(context);
                  },
                  child: const Text('Etkinliği Buluta Yayınla', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}