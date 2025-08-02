import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class IkhfaPage extends StatefulWidget {
  @override
  _IkhfaPageState createState() => _IkhfaPageState();
}

class _IkhfaPageState extends State<IkhfaPage> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isBlurred = true;

  final List<Map<String, String>> ikhfaLetters = [
    {
      'letter': 'ت',
      'audio': 'assets/sounds/ikhfa_ta.mp3',
      'exampleAudio': 'assets/sounds/contoh_ta.mp3',
      'example': 'وَلَا أَنتُمْ عَابِدُونَ (Al-Kafirun: 5)',
      'explanation': 'Nun mati bertemu huruf "ت", jadi bacaan disembunyikan dengan dengung.',
    },
    {
      'letter': 'ث',
      'audio': 'assets/sounds/ikhfa_sa.mp3',
      'exampleAudio': 'assets/sounds/contoh_sa.mp3',
      'example': 'فَأَمَّا مَن ثَقُلَتْ (Al-Qariah: 6)',
      'explanation': 'Nun mati bertemu huruf "ث", jadi bacaan disembunyikan dengan dengung.',
    },
    {
      'letter': 'ج',
      'audio': 'assets/sounds/ikhfa_jim.mp3',
      'exampleAudio': 'assets/sounds/contoh_jim.mp3',
      'example': 'مِّن جُوعٍ (Quraisy: 4)',
      'explanation': 'Nun mati bertemu huruf "ج", jadi bacaan disembunyikan dengan dengung.',
    },
    {
      'letter': 'د',
      'audio': 'assets/sounds/ikhfa_dal.mp3',
      'exampleAudio': 'assets/sounds/contoh_dal.mp3',
      'example': 'جَزَاؤُهُمْ عِندَ رَبِّهِمْ (Al-Bayyinah: 8)',
      'explanation': 'Nun mati bertemu huruf "د", jadi bacaan disembunyikan dengan dengung.',
    },
    {
      'letter': 'ذ',
      'audio': 'assets/sounds/ikhfa_dzal.mp3',
      'exampleAudio': 'assets/sounds/contoh_dzal.mp3',
      'example': 'فَأَنذَرْتُكُمْ نَارًا (Al-Lail: 14)',
      'explanation': 'Nun mati bertemu huruf "ذ", jadi bacaan disembunyikan dengan dengung.',
    },
    {
      'letter': 'ز',
      'audio': 'assets/sounds/ikhfa_zaa.mp3',
      'exampleAudio': 'assets/sounds/contoh_zaa.mp3',
      'example': 'أَنزَلْنَاهُ (Al-Qadr: 1)',
      'explanation': 'Nun mati bertemu huruf "ز", jadi bacaan disembunyikan dengan dengung.',
    },
    {
      'letter': 'س',
      'audio': 'assets/sounds/ikhfa_sin.mp3',
      'exampleAudio': 'assets/sounds/contoh_sin.mp3',
      'example': 'مِّن سِجِّيلٍ (Al-Fiil: 4)',
      'explanation': 'Nun mati bertemu huruf "س", jadi bacaan disembunyikan dengan dengung.',
    },
    {
      'letter': 'ش',
      'audio': 'assets/sounds/ikhfa_syin.mp3',
      'exampleAudio': 'assets/sounds/contoh_syin.mp3',
      'example': 'مِن شَرِّ الْوَسْوَاسِ (An-Nas: 4)',
      'explanation': 'Nun mati bertemu huruf "ش", jadi bacaan disembunyikan dengan dengung.',
    },
    {
      'letter': 'ص',
      'audio': 'assets/sounds/ikhfa_sod.mp3',
      'exampleAudio': 'assets/sounds/contoh_sod.mp3',
      'example': 'عَن صَلَاتِهِمْ (Al-Maun: 5)',
      'explanation': 'Nun mati bertemu huruf "ص", jadi bacaan disembunyikan dengan dengung.',
    },
    {
      'letter': 'ض',
      'audio': 'assets/sounds/ikhfa_dod.mp3',
      'exampleAudio': 'assets/sounds/contoh_dod.mp3',
      'example': '(Surah Al-Maidah: 105) مَنْ ضَلَّ',
      'explanation': 'Nun mati bertemu huruf "ض", jadi bacaan disembunyikan dengan dengung.',
    },
    {
      'letter': 'ط',
      'audio': 'assets/sounds/ikhfa_tha.mp3',
      'exampleAudio': 'assets/sounds/contoh_tha.mp3',
      'example': 'مِن طِينٍِ (As-Saffat: 11)',
      'explanation': 'Nun mati bertemu huruf "ط", jadi bacaan disembunyikan dengan dengung.',
    },
    {
      'letter': 'ظ',
      'audio': 'assets/sounds/ikhfa_dha.mp3',
      'exampleAudio': 'assets/sounds/contoh_dha.mp3',
      'example': ' مِنْ ظُهُوْرِهَا وَلٰ (Al-Baqarah: 189)',
      'explanation': 'Nun mati bertemu huruf "ظ", jadi bacaan disembunyikan dengan dengung.',
    },
    {
      'letter': 'ف',
      'audio': 'assets/sounds/ikhfa_fa.mp3',
      'exampleAudio': 'assets/sounds/contoh_fa.mp3',
      'example': 'الْمَنفُوشِ (Al-Qariah: 5)',
      'explanation': 'Nun mati bertemu huruf "ف", jadi bacaan disembunyikan dengan dengung.',
    },
    {
      'letter': 'ق',
      'audio': 'assets/sounds/ikhfa_qaf.mp3',
      'exampleAudio': 'assets/sounds/contoh_qaf.mp3',
      'example': 'كُتُبٌ قَيِّمَةٌ (Al-Bayyinah: 3)',
      'explanation': 'Nun mati bertemu huruf "ق", jadi bacaan disembunyikan dengan dengung.',
    },
    {
      'letter': 'ك',
      'audio': 'assets/sounds/ikhfa_kaf.mp3',
      'exampleAudio': 'assets/sounds/contoh_kaf.mp3',
      'example': 'مِّن كُلِّ أَمْرٍ (Al-Qadr: 4)',
      'explanation': 'Nun mati bertemu huruf "ك", jadi bacaan disembunyikan dengan dengung.',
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
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Text(
              explanation,
              style: TextStyle(fontSize: 26),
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
        title: Text("Ikhfa’ Haqiqi"),
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildRoundedSection(
              "Apa itu Ikhfa’?",
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Ikhfa’ Haqiqi berlaku apabila nun mati atau tanwin bertemu salah satu daripada 15 huruf tertentu. Bacaan disembunyikan antara nun dan huruf tersebut, serta dibaca dengan dengung (ghunnah) selama 2 harakat.",
                    style: TextStyle(fontSize: 21, height: 1.6),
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
                                  'assets/ikhfa_letters.gif',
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
                  Text("Bacaan disembunyikan dengan dengung.",
                    style: TextStyle(fontSize: 21),
                  ),
                ],
              ),
            ),
            _buildRoundedSection(
              "Huruf Ikhfa’ (15 huruf)",
              Column(
                children: [
                  GridView.count(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    crossAxisCount: 3,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 2.2,
                    children: ikhfaLetters.map((item) {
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
                            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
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

