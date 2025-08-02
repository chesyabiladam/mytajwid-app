import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'login_page.dart';
import 'pembelajaran_page.dart';
import 'permainan_page.dart';
import 'kuiz_page.dart';
import 'semakan_skor_page.dart'; // ✅ Add this import

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? userName;
  int streakCount = 0;

  final String dailyQuote =
      "“Sebaik-baik kamu adalah yang belajar al-Quran dan mengajarkannya.”";

  @override
  void initState() {
    super.initState();
    fetchUserName();
    checkAndUpdateStreak();
  }

  Future<void> fetchUserName() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      final doc =
      await FirebaseFirestore.instance.collection('users').doc(uid).get();
      if (doc.exists) {
        setState(() {
          userName = doc['fullName'] ?? 'Pengguna';
        });
      }
    }
  }

  Future<void> checkAndUpdateStreak() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final docRef = FirebaseFirestore.instance.collection('users').doc(uid);
    final doc = await docRef.get();

    if (!doc.exists) return;

    final data = doc.data()!;
    final lastActiveStr = data['lastActiveDate'] as String?;
    final currentStreak = data['streak'] ?? 0;

    final today = DateTime.now();
    final todayStr = "${today.year}-${today.month}-${today.day}";

    if (lastActiveStr == todayStr) {
      setState(() {
        streakCount = currentStreak;
      });
      return;
    }

    DateTime? lastDate;
    try {
      final parts = lastActiveStr?.split('-');
      if (parts != null && parts.length == 3) {
        lastDate = DateTime(
            int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]));
      }
    } catch (_) {}

    int newStreak = 1;
    if (lastDate != null) {
      final diff = today.difference(lastDate).inDays;
      if (diff == 1) {
        newStreak = currentStreak + 1;
      } else if (diff == 0) {
        newStreak = currentStreak;
      }
    }

    await docRef.update({
      'streak': newStreak,
      'lastActiveDate': todayStr,
    });

    setState(() {
      streakCount = newStreak;
    });
  }

  void _logout() async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA0CFB5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3C7962),
        elevation: 0,
        toolbarHeight: 0,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xFF3C7962),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.menu, color: Colors.white),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text(
                        "Halaman Utama",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Assalamualaikum, ${userName ?? '...'} 👋",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  PopupMenuButton<String>(
                    icon: const CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, color: Color(0xFF3C7962)),
                    ),
                    onSelected: (value) {
                      if (value == 'logout') {
                        _logout();
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'logout',
                        child: Text("Log Keluar"),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Main content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF9F0),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // 🔥 Streak Box
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            "🔥 Streak: $streakCount hari berturut-turut",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF3C7962),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // ⬜ Buttons
                      GridView.count(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          _buildMenuButton(
                            icon: Icons.menu_book,
                            label: "Pembelajaran",
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => PembelajaranPage()),
                              );
                            },
                          ),
                          _buildMenuButton(
                            icon: Icons.videogame_asset,
                            label: "Permainan",
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => PermainanPage()),
                              );
                            },
                          ),
                          _buildMenuButton(
                            icon: Icons.quiz,
                            label: "Kuiz",
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => KuizPage()),
                              );
                            },
                          ),
                          _buildMenuButton(
                            icon: Icons.bar_chart,
                            label: "Semak Skor",
                            onTap: () {
                              final userId = FirebaseAuth.instance.currentUser?.uid;
                              if (userId != null) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SemakanSkorPage(userId: userId),
                                  ),
                                );
                              }
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // 📖 Quote Box
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.format_quote,
                                color: Color(0xFF3C7962), size: 28),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                dailyQuote,
                                style: const TextStyle(
                                  color: Color(0xFF3C7962),
                                  fontSize: 18,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF3C7962),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
