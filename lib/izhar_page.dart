import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class IzharPage extends StatefulWidget {
  @override
  _IzharPageState createState() => _IzharPageState();
}

class _IzharPageState extends State<IzharPage> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isBlurred = true;

  final List<Map<String, String>> izharLetters = [
    {
      'letter': 'ء',
      'audio': 'assets/sounds/izhar_ain.mp3',
      'exampleAudio': 'assets/sounds/contoh_ain.mp3',
      'example': 'مِنْ أَخِيهِ',
      'explanation': 'Nun mati bertemu huruf "ء", jadi dibaca jelas (Izhar).',
    },
    {
      'letter': 'ه',
      'audio': 'assets/sounds/Izhar_haa.mp3',
      'exampleAudio': 'assets/sounds/contoh_haa.mp3',
      'example': 'يَنْهَوْنَ',
      'explanation': 'Nun mati bertemu huruf "ه", jadi dibaca jelas (Izhar).',
    },
    {
      'letter': 'ع',
      'audio': 'assets/sounds/Izhar_ngain.mp3',
      'exampleAudio': 'assets/sounds/contoh_ngain.mp3',
      'example': 'مِنْ عَلَقَةٍ',
      'explanation': 'Nun mati bertemu huruf "ع", jadi dibaca jelas (Izhar).',
    },
    {
      'letter': 'ح',
      'audio': 'assets/sounds/Izhar_ha.mp3',
      'exampleAudio': 'assets/sounds/contoh_ha.mp3',
      'example': 'إِنْ حِسَابُهُمٍْ',
      'explanation': 'Nun mati bertemu huruf "ح", jadi dibaca jelas (Izhar).',
    },
    {
      'letter': 'غ',
      'audio': 'assets/sounds/Izhar_ghain.mp3',
      'exampleAudio': 'assets/sounds/contoh_ghain.mp3',
      'example': 'نُزُلًۭا مِّنْ غَفُورٍۢ رَّحِيمٍۢ',
      'explanation': 'Nun mati bertemu huruf "غ", jadi dibaca jelas (Izhar).',
    },
    {
      'letter': 'خ',
      'audio': 'assets/sounds/Izhar_kha.mp3',
      'exampleAudio': 'assets/sounds/contoh_kha.mp3',
      'example': 'مِّنْ خَوْفٍ',
      'explanation': 'Nun mati bertemu huruf "خ", jadi dibaca jelas (Izhar).',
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
      print('Audio error: $e');
    }
  }

  void _showExplanationDialog(String example, String explanation, String exampleAudioPath) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Contoh & Penjelasan', style: TextStyle(fontSize: 20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.play_circle_fill),
                  iconSize: 40,
                  onPressed: () => _playAudio(exampleAudioPath),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    example,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Text(
              explanation,
              style: TextStyle(fontSize: 22),
            ),
          ],
        ),
        actions: [
          TextButton(
            child: Text('Tutup', style: TextStyle(fontSize: 16)),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }


  Widget _buildRoundedSection(String title, Widget content) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.all(18),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFA0CFB5),
      appBar: AppBar(
        backgroundColor: Color(0xFF3C7962),
        title: Text("Izhar"),
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildRoundedSection(
              "Apa itu Izhar?",
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Izhar bermaksud 'jelas'. Ia berlaku apabila nun mati atau tanwin bertemu dengan huruf halki: ء، ه، ع، ح، غ, dan خ.",
                    style: TextStyle(fontSize: 22, height: 1.6),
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
                                  'assets/izhar_letters.gif',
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
                  SizedBox(height: 12),
                  Text(
                    "Bunyi nun atau tanwin disebut dengan jelas tanpa dengung.",
                    style: TextStyle(fontSize: 22),
                  ),
                ],
              ),
            ),
            _buildRoundedSection(
              "Huruf yang terlibat",
              Column(
                children: [
                  GridView.count(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 2.5,
                    children: izharLetters.map((item) {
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
                            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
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
