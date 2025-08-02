import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:just_audio/just_audio.dart'; // Import just_audio
import 'dart:ui';  // For BackdropFilter
import 'home_page.dart';

class TekaTekiPage extends StatefulWidget {
  @override
  _TekaTekiPageState createState() => _TekaTekiPageState();
}

class _TekaTekiPageState extends State<TekaTekiPage> {
  final AudioPlayer _audioPlayer = AudioPlayer(); // Audio player for sound effect

  String question = '';
  List<String> options = [];
  String correctAnswer = '';
  String explanation = '';
  int currentQuestionIndex = 0;
  bool isAnswerSelected = false;
  bool showExplanation = false;  // To show explanation in the middle
  bool showIncorrectPopup = false;  // To show popup message for incorrect answer
  bool isQuizCompleted = false;  // To track if the quiz is completed
  int totalQuestions = 0;  // Variable to hold the total number of questions

  // Correct and Incorrect sound assets
  String correctSoundUrl = 'assets/sounds/correct_sound.mp3'; // Correct sound asset path
  String incorrectSoundUrl = 'assets/sounds/incorrect_sound.mp3'; // Incorrect sound asset path

  // Function to load question from Firestore
  Future<void> loadQuestion() async {
    if (currentQuestionIndex >= totalQuestions) {
      setState(() {
        question = "Tiada Soalan Lagi!";
        options = [];
        explanation = '';
        isQuizCompleted = true; // Mark the quiz as completed when no more questions
      });
      return;
    }

    try {
      String docId = 'question_${currentQuestionIndex + 1}';

      var questionData = await FirebaseFirestore.instance
          .collection('teka_tekis')
          .doc(docId)
          .get();

      if (questionData.exists) {
        setState(() {
          question = questionData['question'];
          options = List<String>.from(questionData['answers']);
          correctAnswer = questionData['correctAnswer'];
          explanation = questionData['explanation'];
          isAnswerSelected = false;
          showExplanation = false;
          showIncorrectPopup = false;
        });
      }
    } catch (e) {
      print('Error loading question: $e');
      setState(() {
        question = "Error loading question!";
        options = [];
        explanation = '';
      });
    }
  }

  // Function to load the total number of questions
  Future<void> loadTotalQuestions() async {
    try {
      var querySnapshot = await FirebaseFirestore.instance
          .collection('teka_tekis')
          .get();

      setState(() {
        totalQuestions = querySnapshot.docs.length;  // Set totalQuestions to the number of documents
      });
      loadQuestion();  // Load the first question after getting total questions
    } catch (e) {
      print('Error loading total questions: $e');
    }
  }

  // Function to play sound based on answer (correct/incorrect)
  Future<void> playSound(String soundType) async {
    try {
      String soundFile = soundType == 'correct' ? correctSoundUrl : incorrectSoundUrl;

      await _audioPlayer.setAsset(soundFile); // Set the sound URL/asset
      _audioPlayer.play(); // Play the sound effect
    } catch (e) {
      print('Error playing sound: $e');
    }
  }

  // Function to check the selected answer
  void checkAnswer(String selectedAnswer) {
    if (selectedAnswer == correctAnswer) {
      setState(() {
        showExplanation = true;  // Show explanation in the middle of the screen
      });

      // Play correct sound
      playSound('correct');
    } else {
      setState(() {
        showIncorrectPopup = true;  // Show incorrect popup message
      });

      // Play incorrect sound
      playSound('incorrect');

      // Hide the popup after 1 second and enable buttons again
      Future.delayed(const Duration(seconds: 1), () {
        setState(() {
          showIncorrectPopup = false;
          isAnswerSelected = false;
        });
      });
    }

    setState(() {
      isAnswerSelected = true;
    });
  }

  // Function to load the next question
  void nextQuestion() {
    if (currentQuestionIndex < totalQuestions - 1) {
      setState(() {
        currentQuestionIndex++;
        loadQuestion();
        isAnswerSelected = false;
      });
    } else {
      setState(() {
        isQuizCompleted = true;  // Mark quiz as completed after the last question
        question = "Tiada Soalan Lagi!"; // Display "No more questions!"
        options = [];
      });
    }
  }

  // Function to handle tapping anywhere to go to next question
  void onTapToProceed() {
    if (showExplanation && !isQuizCompleted) {
      nextQuestion();
    }
  }

  // Function to restart the quiz (retry)
  void retryQuiz() {
    setState(() {
      currentQuestionIndex = 0;
      isQuizCompleted = false;
      loadQuestion();
    });
  }

  // Function to navigate back to the home screen
  void goToHome() {
    Navigator.pop(context); // Navigate back to the previous screen (home screen)
  }

  // Function to navigate to the home page (can be changed to your actual home screen)
  void goToHomePage() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomePage()), // Replace 'HomePage()' with your home screen widget
    );
  }

  @override
  void initState() {
    super.initState();
    loadTotalQuestions();  // Load the total number of questions from Firestore
  }

  @override
  void dispose() {
    _audioPlayer.dispose(); // Dispose of the audio player when done
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF3C7962),
        title: Padding(
          padding: const EdgeInsets.only(left: 80), // Move title slightly to the left
          child: const Text(
            'Cabar Teka',
            style: TextStyle(color: Colors.white),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); // Back button functionality
          },
        ),
        actions: [
          // Add the question number (e.g., 1/3)
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: Text(
              isQuizCompleted
                  ? ""
                  : '${currentQuestionIndex + 1}/$totalQuestions', // Show question number
              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: Colors.white), // White color text
            ),
          ),
        ],
      ),
      body: GestureDetector(
        onTap: onTapToProceed,
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.asset(
                'assets/bgmytajwid.png',
                fit: BoxFit.cover,
              ),
            ),

            // Content (Question, Options, etc.)
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  // Display question (Thicker box vertically)
                  Container(
                    padding: const EdgeInsets.all(50),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [BoxShadow(color: Colors.grey, blurRadius: 5)],
                    ),
                    child: Text(
                      question,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Display options as buttons (Thicker buttons vertically)
                  Expanded(
                    child: ListView.builder(
                      itemCount: options.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: ElevatedButton(
                            onPressed: isAnswerSelected || isQuizCompleted
                                ? null
                                : () => checkAnswer(options[index]),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 35),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              backgroundColor: const Color(0xFF3C7962),
                            ),
                            child: Text(
                              '${String.fromCharCode(97 + index)}) ${options[index]}',
                              style: const TextStyle(fontSize: 23, color: Colors.white),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Show explanation in the middle of the screen after correct answer
            if (showExplanation && !isQuizCompleted)
              Positioned(
                top: MediaQuery.of(context).size.height * 0.28,  // Adjust the explanation box position slightly higher
                left: 20,
                right: 20,
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
                  child: Container(
                    color: Colors.transparent,
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.all(30),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: const [BoxShadow(color: Colors.grey, blurRadius: 5)],
                        ),
                        width: 350,
                        child: Column(
                          children: [
                            // "Correct Answer!" inside the explanation box
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(Icons.check_circle, color: Colors.green),
                                SizedBox(width: 10),
                                Text(
                                  'Jawapan Betul!',
                                  style: TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            // "Penjelasan:" label
                            Text(
                              'Penjelasan:',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 21,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(height: 10),
                            // Explanation text
                            Text(
                              explanation,
                              style: const TextStyle(fontSize: 20),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

            // Show incorrect popup slightly above
            if (showIncorrectPopup)
              Positioned(
                bottom: 70,
                left: 20,
                right: 20,
                child: Container(
                  color: Colors.black.withOpacity(0.7),
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  child: const Text(
                    'Salah, cuba lagi!',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

            // Retry button when quiz is completed
            if (isQuizCompleted)
              Positioned(
                bottom: 450,
                left: MediaQuery.of(context).size.width * 0.2,
                right: MediaQuery.of(context).size.width * 0.2,
                child: ElevatedButton(
                  onPressed: retryQuiz,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    backgroundColor: const Color(0xFF3C7962),
                  ),
                  child: const Text(
                    'Cuba Semula',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),

            // "Go to Home" button after quiz is completed
            if (isQuizCompleted)
              Positioned(
                bottom: 370,
                left: MediaQuery.of(context).size.width * 0.2,
                right: MediaQuery.of(context).size.width * 0.2,
                child: ElevatedButton(
                  onPressed: goToHome,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    backgroundColor: const Color(0xFF3C7962),
                  ),
                  child: const Text(
                    'Ke Halaman Permainan',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),

            // "Go to Home Page" button
            if (isQuizCompleted)
              Positioned(
                bottom: 290,
                left: MediaQuery.of(context).size.width * 0.2,
                right: MediaQuery.of(context).size.width * 0.2,
                child: ElevatedButton(
                  onPressed: goToHomePage,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    backgroundColor: const Color(0xFF3C7962),
                  ),
                  child: const Text(
                    'Ke Halaman Utama',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
