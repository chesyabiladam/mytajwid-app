import 'package:flutter/material.dart';
import 'pengenalan_page.dart';
import 'izhar_page.dart';
import 'ikhfa_page.dart';
import 'iqlab_page.dart';
import 'idgham_page.dart';

class PembelajaranPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            Icon(Icons.menu_book, color: Colors.white, size: 28),
            SizedBox(width: 8),
            Text("Pembelajaran", style: TextStyle(color: Colors.white)),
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
              _buildButton(context, "Pengenalan kepada Tajwid", PengenalanPage()),
              SizedBox(height: 24),
              _buildButton(context, "Izhar", IzharPage()),
              SizedBox(height: 24),
              _buildButton(context, "Ikhfa", IkhfaPage()),
              SizedBox(height: 24),
              _buildButton(context, "Iqlab", IqlabPage()),
              SizedBox(height: 24),
              _buildButton(context, "Idgham", IdghamPage()),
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
          backgroundColor: Color.fromRGBO(80, 121, 98, 0.6),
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


