import 'package:flutter/material.dart';

class PengenalanPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA0CFB5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3C7962),
        title: const Text(
          "Pengenalan kepada Tajwid",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.95),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
            ],
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  "Apa itu Tajwid?",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3C7962),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Text(
                  "Tajwid bermaksud memperelokkan atau memperindahkan bacaan al-Quran. Ia adalah ilmu yang membimbing cara melafazkan huruf-huruf Arab dengan betul mengikut sifat, makhraj dan hukum tertentu.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, height: 1.6),
                ),
              ),

              const SizedBox(height: 24),
              Align(
                alignment: Alignment.center,
                child: Text(
                  "Kenapa perlu belajar ilmu Tajwid?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3C7962),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Text(
                  "Ilmu tajwid membantu menjaga keaslian bacaan al-Quran yang diturunkan kepada Nabi Muhammad SAW. Tanpa ilmu ini, kita mungkin membaca secara salah dan mengubah makna ayat.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, height: 1.6),
                ),
              ),

              const SizedBox(height: 24),
              Center(
                child: Text(
                "Tujuan mempelajari tajwid adalah untuk menjaga keaslian bacaan al-Quran dan mengelakkan kesalahan dalam makna.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, height: 1.6),
              ),
              ),

              const SizedBox(height: 32),
              Align(
                alignment: Alignment.center,
                child: Text(
                  "Hukum mempelajari ilmu Tajwid",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3C7962),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "Hukum mempelajari ilmu tajwid adalah Fardu Kifayah.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Hukum mengamalkan tajwid ketika membaca Al-Quran adalah Fardu Ain.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: Color(0xFF3C7962).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Color(0xFF3C7962), width: 1.5),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("Fardu Ain", style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 6),
                          Text("• Wajib untuk semua"),
                          Text("• Contoh: Solat fardhu"),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      margin: const EdgeInsets.only(left: 8),
                      decoration: BoxDecoration(
                        color: Color(0xFF3C7962).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Color(0xFF3C7962), width: 1.5),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("Fardu Kifayah", style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 6),
                          Text("• Wajib untuk sebahagian"),
                          Text("• Contoh: Solat jenazah"),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              Align(
                alignment: Alignment.center,
                child: Text(
                  "Makhraj Huruf",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3C7962),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              Column(
                children: [
                  const Text(
                    "Makraj huruf bermaksud tempat keluarnya sebutan huruf-huruf hija’iyah (28 huruf).",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      'assets/makhraj_horizontal.png',
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(height: 32),
                  _buildMakhrajWithImage("Al-Jauf", "Huruf keluar dari rongga mulut dan rongga kerongkong. Contoh huruf: و ا ى", 'assets/makhraj_aljauf.jpg'),
                  _buildMakhrajWithImage("Al-Halqu", "Huruf keluar dari kerongkong. Contoh huruf: ء هـ ع ح غ خ", 'assets/makhraj_alhalqu.jpg'),
                  _buildMakhrajWithImage("Al-Lisan", "Huruf keluar dari lidah. Contoh huruf: ق ك ل ن ر ط د ت ص ز س ش ج ي", 'assets/makhraj_allisan.jpg'),
                  _buildMakhrajWithImage("As-Syafatain", "Huruf keluar dari bibir mulut. Contoh huruf: ف ب م و", 'assets/makhraj_assyafatain.jpg'),
                  _buildMakhrajWithImage("Al-Khaisyum", "Suara ghunnah (dengung) keluar dari rongga hidung.", 'assets/makhraj_alkhaisyum.jpg'),
                  const SizedBox(height: 32),
                ],
              ),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF3C7962),
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Kembali",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMakhrajWithImage(String title, String content, String assetPath) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF3C7962).withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFF3C7962), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3C7962),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            content,
            style: const TextStyle(fontSize: 16, height: 1.5),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(assetPath, fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }
}
