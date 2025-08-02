import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class IdghamPage extends StatefulWidget {
  @override
  _IdghamPageState createState() => _IdghamPageState();
}

class _IdghamPageState extends State<IdghamPage> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isBlurred = true;

  final List<Map<String, String>> idghamLetters = [
    {
      'letter': 'ي',
      'type': 'ghunnah',
      'audio': 'assets/sounds/idgham_ya.mp3',
      'exampleAudio': 'assets/sounds/contoh_idgham_ya.mp3',
      'example': 'يَوْمَئِذٍ يَصْدُرُ ٱلنَّاسُ أَشْتَاتًا (QS Az-Zalzalah: 6)',
      'explanation': 'Nun mati bertemu huruf "ي", maka berlaku Idgham dengan dengung (ghunnah).',
    },
    {
      'letter': 'ن',
      'type': 'ghunnah',
      'audio': 'assets/sounds/idgham_nun.mp3',
      'exampleAudio': 'assets/sounds/contoh_idgham_nun.mp3',
      'example': 'فَذُوقُوا۟ فَلَن نَّزِيدَكُمْ إِلَّا عَذَابًا (QS An-Naba: 30)',
      'explanation': 'Nun mati bertemu huruf "ن", maka berlaku Idgham dengan dengung (ghunnah).',
    },
    {
      'letter': 'م',
      'type': 'ghunnah',
      'audio': 'assets/sounds/idgham_mim.mp3',
      'exampleAudio': 'assets/sounds/contoh_idgham_mim.mp3',
      'example': 'وَلَآ أَنَا۠ عَابِدٌ مَّا عَبَدتُّمْ (QS Al-Kafirun: 4)',
      'explanation': 'Nun mati bertemu huruf "م", maka berlaku Idgham dengan dengung (ghunnah).',
    },
    {
      'letter': 'و',
      'type': 'ghunnah',
      'audio': 'assets/sounds/idgham_wau.mp3',
      'exampleAudio': 'assets/sounds/contoh_idgham_wau.mp3',
      'example': 'تَبَّتْ يَدَآ أَبِى لَهَبٍ وَتَبَّ (QS Al-Lahab: 1)',
      'explanation': 'Nun mati bertemu huruf "و", maka berlaku Idgham dengan dengung (ghunnah).',
    },
    {
      'letter': 'ل',
      'type': 'no_ghunnah',
      'audio': 'assets/sounds/idgham_lam.mp3',
      'exampleAudio': 'assets/sounds/contoh_idgham_lam.mp3',
      'example': 'وَلَلْءَاخِرَةُ خَيْرٌ لَّكَ مِنَ ٱلْأُولَىٰ (QS Ad-Dhuha: 4)',
      'explanation': 'Nun mati bertemu huruf "ل", maka berlaku Idgham tanpa dengung (tanpa ghunnah).',
    },
    {
      'letter': 'ر',
      'type': 'no_ghunnah',
      'audio': 'assets/sounds/idgham_raa.mp3',
      'exampleAudio': 'assets/sounds/contoh_idgham_raa.mp3',
      'example': 'جَزَآءً مِّن رَّبِّكَ (An-Naba: 36)',
      'explanation': 'Nun mati bertemu huruf "ر", maka berlaku Idgham tanpa dengung (tanpa ghunnah).',
    },
  ];





  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  void _playAudio(String path) async {
    try {
      await _audioPlayer.setAsset(path);
      _audioPlayer.play();
    } catch (e) {
      print('Audio error: \$e');
    }
  }

  void _showExplanationDialog(String example, String explanation, String audioPath) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Contoh & Penjelasan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.play_circle_fill),
                  iconSize: 36,
                  onPressed: () => _playAudio(audioPath),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    example,
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Text(
              explanation,
              style: TextStyle(fontSize: 25),
            ),
          ],
        ),
        actions: [
          TextButton(
            child: Text('Tutup'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildRoundedSection(String title, Widget content) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          content,
        ],
      ),
    );
  }

  Widget _buildLetterGrid(String label, String type) {
    final filtered = idghamLetters.where((e) => e['type'] == type).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        SizedBox(height: 8),
        GridView.count(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 2.5,
          children: filtered.map((item) {
            return GestureDetector(
              onTap: () => _playAudio(item['audio']!),
              onDoubleTap: () => _showExplanationDialog(
                item['example']!,
                item['explanation']!,
                item['exampleAudio']!,
              ),
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 4,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
                child: Text(
                  item['letter']!,
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFA0CFB5),
      appBar: AppBar(
        backgroundColor: Color(0xFF3C7962),
        title: Text("Idgham"),
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildRoundedSection(
              "Apa itu Idgham?",
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Idgham bermaksud "menggabungkan". Ia berlaku apabila nun mati atau tanwin bertemu dengan salah satu daripada 6 huruf Idgham.\n\n'
                        'Idgham terbahagi kepada dua:\n'
                        '1. Dengan dengung (ghunnah): ي، ن، م، و\n'
                        '2. Tanpa dengung: ل، ر',
                    style: TextStyle(fontSize: 22),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _isBlurred = false;
                            });
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Stack(
                              children: [
                                Image.asset(
                                  'assets/idgham_letters.gif',
                                  fit: BoxFit.cover,
                                ),
                                if (_isBlurred)
                                  Positioned.fill(
                                    child: BackdropFilter(
                                      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                                      child: Container(
                                        color: Colors.black.withOpacity(0.3),
                                        child: Center(
                                          child: Icon(Icons.play_circle_fill,
                                              size: 50, color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            'assets/izhar_illustration.jpg',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            _buildRoundedSection(
              "Huruf yang terlibat",
              Column(
                children: [
                  _buildLetterGrid("Idgham Ma‘a Ghunnah", 'ghunnah'),
                  SizedBox(height: 16),
                  _buildLetterGrid("Idgham Bila Ghunnah", 'no_ghunnah'),
                  SizedBox(height: 12),
                  Text(
                    "📌 Klik huruf untuk dengar audio.\n📌 Klik dua kali untuk lihat penjelasan.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black87, fontSize: 17),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
