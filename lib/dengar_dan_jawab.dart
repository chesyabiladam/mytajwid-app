// Import dependencies
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:just_audio/just_audio.dart';
import 'dart:ui';

class DengarDanJawabPage extends StatefulWidget {
  @override
  _DengarDanJawabPageState createState() => _DengarDanJawabPageState();
}

class _DengarDanJawabPageState extends State<DengarDanJawabPage> {
  final Map<String, Offset> audioPositions = {};
  final Map<String, Offset> hukumPositions = {};
  final Map<String, String> matchedLines = {};
  final Map<String, AudioPlayer> audioPlayers = {};

  List<Map<String, dynamic>> questionDocs = [];
  int currentIndex = 0;
  int correctScore = 0;
  bool isChecking = false;
  bool isLoading = true;
  double globalYOffset = -107.0;

  List<Map<String, dynamic>> audios = [];
  List<String> options = [];
  List<String> explanations = [];

  String? selectedAudio;

  @override
  void initState() {
    super.initState();
    fetchAllLevel1Questions();
  }

  Future<void> fetchAllLevel1Questions() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('dengar_dan_jawab')
        .where('level', isEqualTo: 1)
        .get();

    questionDocs = snapshot.docs.map((doc) => doc.data()).toList();
    questionDocs.shuffle();
    if (questionDocs.isNotEmpty) {
      loadQuestion(questionDocs[currentIndex]);
    } else {
      setState(() => isLoading = false);
    }
  }

  Future<void> loadQuestion(Map<String, dynamic> data) async {
    matchedLines.clear();
    audioPositions.clear();
    hukumPositions.clear();
    selectedAudio = null;
    isChecking = false;

    audios = List<Map<String, dynamic>>.from(data['audios']);
    options = List<String>.from(data['options']);
    explanations = List<String>.from(data['explanations'] ?? []);
    audios.shuffle();
    options.shuffle();

    for (final player in audioPlayers.values) {
      await player.dispose();
    }
    audioPlayers.clear();

    for (final audio in audios) {
      final label = audio['label'];
      final url = audio['url'];

      if (url != null && url.toString().trim().isNotEmpty) {
        try {
          final player = AudioPlayer();
          await player.setUrl(url);
          audioPlayers[label] = player;
        } catch (e) {
          print("Error loading audio for $label: $e");
        }
      }
    }

    setState(() => isLoading = false);
  }

  void checkAnswers() {
    final currentCorrect = audios.where((audio) {
      final label = audio['label'];
      final correct = audio['correctAnswer'] ?? audio['correctAnswers'];
      return matchedLines[label] == correct;
    }).length;
    correctScore += currentCorrect;

    showExplanationPopup();
  }

  void showExplanationPopup() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Penjelasan Jawapan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: explanations.map((e) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Text(e, style: TextStyle(fontSize: 20)),
          )).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() => isChecking = true);
            },
            child: Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void nextQuestionOrFinish() {
    if (currentIndex + 1 < questionDocs.length) {
      currentIndex++;
      loadQuestion(questionDocs[currentIndex]);
    } else {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text('Keputusan Akhir'),
          content: Text('Markah: $correctScore / ${questionDocs.length * audios.length}'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  currentIndex = 0;
                  correctScore = 0;
                  isLoading = true;
                });
                questionDocs.shuffle();
                loadQuestion(questionDocs[0]);
              },
              child: Text('Main Semula'),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFA0CFB5),
      appBar: AppBar(
        title: Text('Dengar dan Jawab'),
        backgroundColor: Color(0xFF3C7962),
        foregroundColor: Colors.white,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Stack(
        children: [
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: Column(
                children: [
                  SizedBox(
                    height: 420,
                    child: Center(
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.85,
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 8,
                              offset: Offset(2, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: audios.map((audio) {
                                final label = audio['label'];
                                return GestureDetector(
                                  onTap: () async {
                                    for (final player in audioPlayers.values) {
                                      await player.stop();
                                    }
                                    audioPlayers[label]?.seek(Duration.zero);
                                    audioPlayers[label]?.play();
                                    setState(() => selectedAudio = label);
                                  },
                                  child: MeasureWidget(
                                    key: ValueKey(label),
                                    id: label,
                                    side: 'left',
                                    dyOffset: 0.0,
                                    onPosition: (offset) => audioPositions[label] = offset,
                                    child: Container(
                                      width: 130,
                                      height: 50,
                                      alignment: Alignment.center,
                                      margin: EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: selectedAudio == label ? Color(0xFF3C7962) : Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
                                      ),
                                      child: Text(label,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: selectedAudio == label ? Colors.white : Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: options.map((option) {
                                return GestureDetector(
                                  onTap: () {
                                    if (selectedAudio != null) {
                                      setState(() {
                                        matchedLines[selectedAudio!] = option;
                                        selectedAudio = null;
                                      });
                                    }
                                  },
                                  child: MeasureWidget(
                                    key: ValueKey(option),
                                    id: option,
                                    side: 'right',
                                    dyOffset: 0.0,
                                    onPosition: (offset) => hukumPositions[option] = offset,
                                    child: Container(
                                      width: 130,
                                      height: 50,
                                      alignment: Alignment.center,
                                      margin: EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: Color(0xFF3C7962), width: 2.5),
                                        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
                                      ),
                                      child: Text(option,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                      if (!isChecking) {
                        checkAnswers();
                      } else {
                        nextQuestionOrFinish();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF3C7962),
                      padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      isChecking ? 'Soalan Seterusnya' : 'Semak Jawapan',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
          IgnorePointer(
            child: CustomPaint(
              size: Size.infinite,
              painter: LinePainter(
                audioPositions: audioPositions,
                hukumPositions: hukumPositions,
                matches: matchedLines,
                globalYOffset: globalYOffset,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- LinePainter and MeasureWidget below remain unchanged ---
class LinePainter extends CustomPainter {
  final Map<String, Offset> audioPositions;
  final Map<String, Offset> hukumPositions;
  final Map<String, String> matches;
  final double globalYOffset;

  LinePainter({
    required this.audioPositions,
    required this.hukumPositions,
    required this.matches,
    this.globalYOffset = 0.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..strokeWidth = 4;
    final colors = [Colors.red, Colors.green, Colors.blue];
    int i = 0;
    matches.forEach((audio, hukum) {
      final start = audioPositions[audio];
      final end = hukumPositions[hukum];
      if (start != null && end != null) {
        paint.color = colors[i % colors.length];
        canvas.drawLine(
          Offset(start.dx, start.dy + globalYOffset),
          Offset(end.dx, end.dy + globalYOffset),
          paint,
        );
        i++;
      }
    });
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class MeasureWidget extends StatefulWidget {
  final Widget child;
  final String id;
  final String side;
  final double dyOffset;
  final Function(Offset) onPosition;

  const MeasureWidget({
    Key? key,
    required this.child,
    required this.id,
    required this.side,
    required this.onPosition,
    this.dyOffset = 0.0,
  }) : super(key: key);

  @override
  _MeasureWidgetState createState() => _MeasureWidgetState();
}

class _MeasureWidgetState extends State<MeasureWidget> {
  final GlobalKey _key = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _sendOffset());
  }

  @override
  void didUpdateWidget(covariant MeasureWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    WidgetsBinding.instance.addPostFrameCallback((_) => _sendOffset());
  }

  void _sendOffset() {
    final renderBox = _key.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox != null) {
      final topLeft = renderBox.localToGlobal(Offset.zero);
      final centerY = topLeft.dy + renderBox.size.height / 2 + widget.dyOffset;
      final centerX = widget.side == 'left' ? topLeft.dx + renderBox.size.width : topLeft.dx;
      widget.onPosition(Offset(centerX, centerY));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(key: _key, child: widget.child);
  }
}
