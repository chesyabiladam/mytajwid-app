import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:math';

class SeretJatuhPage extends StatefulWidget {
  @override
  _SeretJatuhPageState createState() => _SeretJatuhPageState();
}

class _SeretJatuhPageState extends State<SeretJatuhPage> {
  List<String> options = [];
  List<Map<String, dynamic>> questions = [];
  Map<int, String?> droppedAnswers = {};
  bool showResults = false;

  @override
  void initState() {
    super.initState();
    fetchRandomSet();
  }

  Future<void> fetchRandomSet() async {
    final snapshot = await FirebaseFirestore.instance.collection('seretJatuh').get();
    final allDocs = snapshot.docs;
    if (allDocs.isNotEmpty) {
      final randomDoc = allDocs[Random().nextInt(allDocs.length)];
      final data = randomDoc.data();

      setState(() {
        options = List<String>.from(data['options']);
        questions = List<Map<String, dynamic>>.from(data['questions']);
        droppedAnswers = {};
        showResults = false;
      });
    }
  }

  void checkAnswers() {
    setState(() {
      showResults = true;
    });
  }

  void resetPage() {
    fetchRandomSet();
  }

  Widget buildDraggable(String answer) {
    return Draggable<String>(
      data: answer,
      feedback: Material(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.green[700],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(answer, style: TextStyle(color: Colors.white)),
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.4,
        child: buildOptionBox(answer),
      ),
      child: buildOptionBox(answer),
    );
  }

  Widget buildOptionBox(String answer) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Color(0xFF3C7962),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(answer, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }

  Widget buildDropZone(int index) {
    final currentAnswer = droppedAnswers[index];
    final isCorrect = currentAnswer == questions[index]['correctAnswer'];

    return DragTarget<String>(
      onAccept: (data) {
        setState(() {
          droppedAnswers[index] = data;
        });
      },
      builder: (context, candidateData, rejectedData) {
        return GestureDetector(
          onTap: showResults && currentAnswer != null
              ? () => showExplanationDialog(index)
              : null,
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 10),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${index + 1}. ${questions[index]['text']}",
                    style: TextStyle(fontSize: 36)),
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: currentAnswer == null
                        ? Colors.grey[100]
                        : (showResults
                        ? (isCorrect ? Colors.green[100] : Colors.red[100])
                        : Color(0xFFA0CFB5)),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          currentAnswer ?? "Seret jawapan di sini",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: showResults
                                ? (isCorrect ? Colors.green : Colors.red)
                                : Colors.black87,
                          ),
                        ),
                      ),
                      if (showResults && currentAnswer != null)
                        Icon(
                          isCorrect ? Icons.check_circle : Icons.cancel,
                          color: isCorrect ? Colors.green : Colors.red,
                        ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  void showExplanationDialog(int index) {
    showDialog(
      context: context,
      builder: (context) {
        final isCorrect = droppedAnswers[index] == questions[index]['correctAnswer'];
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          backgroundColor: Colors.white,
          title: Row(
            children: [
              Icon(isCorrect ? Icons.check_circle : Icons.cancel,
                  color: isCorrect ? Colors.green : Colors.red),
              SizedBox(width: 8),
              Text(isCorrect ? "Betul!" : "Salah"),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Divider(),
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Penjelasan:", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              SizedBox(height: 6),
              Text(questions[index]['explanation']),
            ],
          ),
          actions: [
            TextButton(
              child: Text("Tutup"),
              onPressed: () => Navigator.pop(context),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFA0CFB5),
      appBar: AppBar(
        backgroundColor: Color(0xFF3C7962),
        title: Text("Seret dan Jatuh"),
      ),
      body: questions.isEmpty
          ? Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Wrap(
              alignment: WrapAlignment.center,
              children: options.map(buildDraggable).toList(),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: questions.length,
                itemBuilder: (context, index) {
                  return buildDropZone(index);
                },
              ),
            ),
            if (!showResults)
              ElevatedButton(
                onPressed: droppedAnswers.length < questions.length
                    ? null
                    : checkAnswers,
                child: Text("Semak Jawapan"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF3C7962),
                ),
              ),
            if (showResults)
              ElevatedButton(
                onPressed: resetPage,
                child: Text("Soalan Seterusnya"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange[800],
                ),
              )
          ],
        ),
      ),
    );
  }
}
