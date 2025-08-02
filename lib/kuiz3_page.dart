import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:just_audio/just_audio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'home_page.dart';

class Kuiz3Page extends StatefulWidget {
  @override
  _Kuiz3PageState createState() => _Kuiz3PageState();
}

class _Kuiz3PageState extends State<Kuiz3Page> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  String question = '';
  List<String> options = [];
  String correctAnswer = '';
  String explanation = '';
  int currentQuestionIndex = 0;
  int totalQuestions = 0;
  bool isQuizCompleted = false;
  bool isLoading = true;

  List<String> userAnswers = [];
  List<Map<String, String>> answerDetails = [];

  int correctCount = 0;
  List<DocumentSnapshot> filteredQuestions = [];

  @override
  void initState() {
    super.initState();
    loadFilteredQuestions();
  }

  Future<void> loadFilteredQuestions() async {
    try {
      var querySnapshot = await FirebaseFirestore.instance
          .collection('kuiz')
          .where('tahap', isEqualTo: 3)
          .get();

      filteredQuestions = querySnapshot.docs;
      totalQuestions = filteredQuestions.length;

      if (totalQuestions > 0) {
        loadQuestion();
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      print('Error loading filtered questions: $e');
    }
  }

  void loadQuestion() {
    if (currentQuestionIndex >= totalQuestions) {
      setState(() {
        isQuizCompleted = true;
      });
      return;
    }

    var questionData = filteredQuestions[currentQuestionIndex].data() as Map<String, dynamic>;

    setState(() {
      question = questionData['question'];
      options = List<String>.from(questionData['options']);
      correctAnswer = questionData['correctAnswer'];
      explanation = questionData['explanation'];
      isLoading = false;
    });
  }

  void moveToNextQuestion() {
    if (currentQuestionIndex < totalQuestions - 1) {
      setState(() {
        currentQuestionIndex++;
        isLoading = true;
      });
      loadQuestion();
    } else {
      setState(() {
        isQuizCompleted = true;
        saveScore();
      });
    }
  }

  void checkAnswer(String selectedAnswer) {
    userAnswers.add(selectedAnswer);

    if (selectedAnswer == correctAnswer) {
      correctCount++;
    }

    answerDetails.add({
      'question': question,
      'userAnswer': selectedAnswer,
      'correctAnswer': correctAnswer,
      'explanation': explanation,
    });

    moveToNextQuestion();
  }

  Future<void> saveScore() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return;

    final quizResultsSnapshot = await FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('quizResults')
        .get();

    int currentBil = quizResultsSnapshot.docs.length + 1;

    await FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('quizResults')
        .add({
      'bil': currentBil,
      'tarikh': '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
      'aktiviti': 'Kuiz3',
      'markah': correctCount,
      'totalSoalan': totalQuestions,
      'answers': answerDetails,
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA0CFB5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3C7962),
        title: const Padding(
          padding: EdgeInsets.only(left: 100),
          child: Text('Kuiz 3', style: TextStyle(color: Colors.white)),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: GestureDetector(
        onTap: moveToNextQuestion,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/bgmytajwid.png',
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  if (isLoading)
                    const Center(child: CircularProgressIndicator()),

                  if (!isQuizCompleted && !isLoading)
                    Container(
                      padding: const EdgeInsets.all(50),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [BoxShadow(color: Colors.grey, blurRadius: 5)],
                      ),
                      child: Text(
                        question,
                        style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),

                  const SizedBox(height: 30),

                  if (!isQuizCompleted && !isLoading)
                    Expanded(
                      child: ListView.builder(
                        itemCount: options.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: ElevatedButton(
                              onPressed: () => checkAnswer(options[index]),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 35),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                backgroundColor: const Color(0xFF3C7962),
                              ),
                              child: Text(
                                '${String.fromCharCode(97 + index)}) ${options[index]}',
                                style: const TextStyle(fontSize: 22, color: Colors.white),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                  if (isQuizCompleted)
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.only(top: 8, bottom: 20),
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 6,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Text(
                              'Skor Akhir: $correctCount / $totalQuestions',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF3C7962),
                              ),
                            ),
                          ),
                          for (var i = 0; i < userAnswers.length; i++)
                            _buildAnswerCard(i + 1, answerDetails[i]),
                          const SizedBox(height: 20),
                          Center(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF3C7962),
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (_) => HomePage()),
                                );
                              },
                              child: const Text(
                                'Ke Halaman Utama',
                                style: TextStyle(fontSize: 16, color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnswerCard(int index, Map<String, String> answer) {
    final isCorrect = answer['userAnswer'] == answer['correctAnswer'];

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Soalan $index: ${answer['question'] ?? '-'}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Jawapan Anda: ${answer['userAnswer']}',
            style: TextStyle(
              color: isCorrect ? Colors.green : Colors.red,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (!isCorrect)
            Text(
              'Jawapan Betul: ${answer['correctAnswer']}',
              style: const TextStyle(
                color: Colors.black87,
                fontStyle: FontStyle.italic,
              ),
            ),
          const SizedBox(height: 6),
          Text(
            'Penjelasan: ${answer['explanation'] ?? '-'}',
            style: const TextStyle(color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
