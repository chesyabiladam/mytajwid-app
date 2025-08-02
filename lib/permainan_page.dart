import 'package:flutter/material.dart';
import 'teka_teki_page.dart';       // Teka Teki
import 'sebut_cerdas_page.dart';    // Sebut Cerdas (Latihan Sebutan)
import 'seret_jatuh_page.dart';     // Seret dan Susun
import 'dengar_dan_jawab.dart';   // Dengar dan Jawab (Cabaran Audio)

class PermainanPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA0CFB5),
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Row(
          children: [
            Spacer(flex: 1),
            Icon(
              Icons.videogame_asset,
              color: Colors.white,
              size: 28,
            ),
            SizedBox(width: 8),
            Text(
              "Permainan",
              style: TextStyle(color: Colors.white),
            ),
            Spacer(flex: 2),
          ],
        ),
        backgroundColor: Color(0xFF3C7962),
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/bgmytajwid.png"),
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildButton(context, "Cabar Teka", TekaTekiPage()),

              SizedBox(height: 20),

              // Kemaskini sini untuk navigate ke SebutCerdasPage
              _buildButton(context, "Sebutan Cerdas", SebutCerdasPage()),

              SizedBox(height: 20),

              _buildButton(context, "Seret dan Susun", SeretJatuhPage()),

              SizedBox(height: 20),

              _buildButton(context, "Dengar dan Jawab", DengarDanJawabPage()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context, String label, Widget page) {
    return SizedBox(
      width: 350,
      height: 100,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color.fromRGBO(60, 121, 98, 0.8),
          padding: EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
        child: Text(
          label,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
