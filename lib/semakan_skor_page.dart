import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'score_detail_page.dart';

class SemakanSkorPage extends StatelessWidget {
  final String userId;

  const SemakanSkorPage({required this.userId, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA0CFB5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3C7962),
        title: const Text('Semakan Skor'),
      ),
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            decoration: const BoxDecoration(
              color: Color(0xFF3C7962),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: const [
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Text('BIL',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text('TARIKH',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Center(
                    child: Text('AKTIVITI',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text('MARKAH',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),

          // Score list
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .doc(userId)
                  .collection('quizResults')
                  .orderBy('bil')
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final results = snapshot.data!.docs;

                if (results.isEmpty) {
                  return const Center(child: Text("Tiada skor dijumpai."));
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: results.length,
                  itemBuilder: (context, index) {
                    final data = results[index].data() as Map<String, dynamic>;

                    return GestureDetector(
                      onTap: () {
                        final answers = data['answers'];
                        if (answers != null && answers is List) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ScoreDetailPage(
                                answers:
                                List<Map<String, dynamic>>.from(answers),
                                bil: data['bil'],
                                tarikh: data['tarikh'],
                              ),
                            ),
                          );
                        }
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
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
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Center(
                                child: Text(
                                  '${data['bil'] ?? index + 1}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Center(
                                child: Text(data['tarikh'] ?? '-'),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Center(
                                child: Text(
                                  data['aktiviti'] ?? '-',
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Builder(
                                builder: (_) {
                                  final correct = int.tryParse(
                                      data['markah']?.toString() ?? '0') ??
                                      0;
                                  final total = int.tryParse(
                                      data['totalSoalan']?.toString() ??
                                          '1') ??
                                      1;
                                  final color =
                                  _getMarkColor(correct, total);

                                  return Text(
                                    _formatMarkah(correct, total),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: color,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // Back button
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3C7962),
                padding:
                const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text('KEMBALI',
                  style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }

  String _formatMarkah(int correct, int total) {
    final percent = ((correct / total) * 100).round();
    return '$correct/$total ($percent%)';
  }

  Color _getMarkColor(int correct, int total) {
    final percent = (correct / total) * 100;
    if (percent >= 80) return Colors.green[700]!;
    if (percent >= 50) return Colors.orange[300]!;
    return Colors.red;
  }
}
