import 'package:flutter/material.dart';
import 'kuiz1_page.dart'; // Import your quiz pages
import 'kuiz2_page.dart';
import 'kuiz3_page.dart';

class KuizPage extends StatelessWidget {  // Changed from KuizSelectionPage to KuizPage
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA0CFB5), // Background color of the page
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white), // Back button
          onPressed: () {
            Navigator.pop(context); // Navigate back to the previous screen
          },
        ),
        title: Row(
          children: [
            Spacer(flex: 1),
            Icon(
              Icons.videogame_asset, // Game icon (you can change to another if needed)
              color: Colors.white,
              size: 28,
            ),
            SizedBox(width: 8),
            Text(
              "Pilih Kuiz", // Title for the Kuiz Page
              style: TextStyle(color: Colors.white), // White text
            ),
            Spacer(flex: 2),
          ],
        ),
        backgroundColor: Color(0xFF3C7962), // AppBar background color
        elevation: 0, // Remove elevation for a clean look
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/bgmytajwid.png"), // PNG image as background
            fit: BoxFit.cover, // Background image cover
            alignment: Alignment.center, // Center the image
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Center the buttons vertically
            crossAxisAlignment: CrossAxisAlignment.center, // Center horizontally
            children: [
              // Kuiz 1 Button
              _buildButton(context, "Kuiz 1", Kuiz1Page()),

              SizedBox(height: 20), // Space between buttons

              // Kuiz 2 Button
              _buildButton(context, "Kuiz 2", Kuiz2Page()),

              SizedBox(height: 20), // Space between buttons

              // Kuiz 3 Button
              _buildButton(context, "Kuiz 3", Kuiz3Page()),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method to build buttons consistently
  Widget _buildButton(BuildContext context, String label, Widget page) {
    return SizedBox(
      width: 350,  // Fixed width for consistent button size
      height: 100,  // Fixed height for a thicker button
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color.fromRGBO(60, 121, 98, 0.8), // Button color with transparency
          padding: EdgeInsets.symmetric(vertical: 16), // Thicker button with vertical padding
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),  // Rounded corners for the button
          ),
        ),
        onPressed: () {
          // Navigate to the corresponding quiz page
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),  // Navigate to the corresponding page
          );
        },
        child: Text(
          label,
          style: TextStyle(
            fontSize: 22,  // Increased font size for the button text
            fontWeight: FontWeight.bold,
            color: Colors.white, // White text color
          ),
        ),
      ),
    );
  }
}
