import 'package:flutter/material.dart';

class ScoreDetailPage extends StatelessWidget {
  final List<Map<String, dynamic>> answers;
  final dynamic bil;
  final String? tarikh;

  const ScoreDetailPage({
    Key? key,
    required this.answers,
    required this.bil,
    required this.tarikh,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA0CFB5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3C7962),
        title: Text('Butiran Skor #$bil'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: answers.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Tarikh: ${tarikh ?? '-'}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    )),
                const SizedBox(height: 16),
              ],
            );
          }

          final item = answers[index - 1];
          final isCorrect = item['userAnswer'] == item['correctAnswer'];

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Soalan ${index}: ${item['question'] ?? '-'}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  'Jawapan Anda: ${item['userAnswer'] ?? '-'}',
                  style: TextStyle(
                    color: isCorrect ? Colors.green : Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (!isCorrect)
                  Text('Jawapan Betul: ${item['correctAnswer'] ?? '-'}',
                      style: const TextStyle(
                          color: Colors.black87, fontStyle: FontStyle.italic)),
                const SizedBox(height: 6),
                Text(
                  'Penjelasan: ${item['explanation'] ?? '-'}',
                  style: const TextStyle(color: Colors.black87),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
