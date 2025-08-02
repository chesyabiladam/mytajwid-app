import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class IqlabPage extends StatefulWidget {
  @override
  _IqlabPageState createState() => _IqlabPageState();
}

class _IqlabPageState extends State<IqlabPage> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isBlurred = true;

  final Map<String, String> iqlabItem = {
    'letter': 'ب',
    'audio': 'assets/sounds/iqlab_ba.mp3',
    'example': 'وَاَمَّا مَنْۢ بَخِلَ',
    'explanation':
    'Nun mati bertemu huruf "ب", nun diganti kepada mim dan dibaca dengan dengung (ghunnah).',
    'exampleAudio': 'assets/sounds/iqlab_example.mp3',
  };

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
                  onPressed: () => _playAudio(exampleAudioPath),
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
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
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
        title: Text("Iqlab"),
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildRoundedSection(
              "Apa itu Iqlab?",
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Iqlab bermaksud "menukar". Ia berlaku apabila nun mati atau tanwin bertemu dengan huruf ب. '
                        'Nun atau tanwin akan ditukar kepada mim dan dibaca dengan dengung (ghunnah).',
                    style: TextStyle(fontSize: 20),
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
                                  'assets/iqlab_letters.gif',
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
                    "Huruf ب menyebabkan perubahan bunyi kepada mim dengan dengung.",
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
            _buildRoundedSection(
              "Huruf yang terlibat",
              Column(
                children: [
                  GestureDetector(
                    onTap: () => _playAudio(iqlabItem['audio']!),
                    onDoubleTap: () => _showExplanationDialog(
                      iqlabItem['example']!,
                      iqlabItem['explanation']!,
                      iqlabItem['exampleAudio']!,
                    ),
                    child: Container(
                      height: 60,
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
                        iqlabItem['letter']!,
                        style:
                        TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                      ),
                    ),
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
