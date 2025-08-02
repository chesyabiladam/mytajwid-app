import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'login_page.dart';
import 'home_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final auth = FirebaseAuth.instance;
  final firestore = FirebaseFirestore.instance;

  int? selectedDay;
  String? selectedMonth;
  int? selectedYear;

  final List<int> days = List.generate(31, (index) => index + 1);
  final List<String> months = [
    "January", "February", "March", "April", "May", "June",
    "July", "August", "September", "October", "November", "December"
  ];
  final List<int> years = List.generate(70, (index) => DateTime.now().year - index);

  bool isLoading = false;
  String? errorMessage;

  Future<void> registerUser() async {
    final fullName = fullNameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();
    final dob = (selectedDay != null && selectedMonth != null && selectedYear != null)
        ? "$selectedDay $selectedMonth $selectedYear"
        : "";

    if (fullName.isEmpty || email.isEmpty || password.isEmpty || dob.isEmpty) {
      setState(() => errorMessage = "Please fill all fields.");
      return;
    }

    if (password != confirmPassword) {
      setState(() => errorMessage = "Passwords do not match");
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final userCredential = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = userCredential.user!.uid;

      await firestore.collection('users').doc(uid).set({
        'fullName': fullName,
        'dob': dob,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
      });

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    } on FirebaseAuthException catch (e) {
      setState(() => errorMessage = e.message);
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF3C7962),
      body: Stack(
        children: [
          Container(
            height: size.height,
            color: const Color(0xFF3C7962),
          ),
          Positioned(
            top: 50,
            left: 16,
            right: 16,
            child: GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                );
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.arrow_back, color: Colors.white, size: 28),
                  SizedBox(width: 8),
                  Text(
                    "Kembali ke log masuk",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            top: size.height * 0.18,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Color(0xFFFFF9F0),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      "Daftar",
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: fullNameController,
                      decoration: const InputDecoration(
                        labelText: "Nama",
                        prefixIcon: Icon(Icons.person_outline),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: "Emel",
                        prefixIcon: Icon(Icons.email_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: "Kata Laluan",
                        prefixIcon: Icon(Icons.lock_outline),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: confirmPasswordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: "Sahkan Kata Laluan",
                        prefixIcon: Icon(Icons.lock_outline),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Tarikh Lahir",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Flexible(
                          child: DropdownButtonFormField<int>(
                            value: selectedDay,
                            hint: const Text("Hari"),
                            decoration: const InputDecoration(border: OutlineInputBorder()),
                            items: days.map((day) => DropdownMenuItem(value: day, child: Text(day.toString()))).toList(),
                            onChanged: (value) => setState(() => selectedDay = value),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: DropdownButtonFormField<String>(
                            value: selectedMonth,
                            isExpanded: true,
                            hint: const Text("Bulan"),
                            decoration: const InputDecoration(border: OutlineInputBorder()),
                            items: [
                              "Januari", "Februari", "Mac", "April", "Mei", "Jun",
                              "Julai", "Ogos", "September", "Oktober", "November", "Disember"
                            ].map((month) => DropdownMenuItem(value: month, child: Text(month))).toList(),
                            onChanged: (value) => setState(() => selectedMonth = value),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: DropdownButtonFormField<int>(
                            value: selectedYear,
                            hint: const Text("Tahun"),
                            decoration: const InputDecoration(border: OutlineInputBorder()),
                            items: years.map((year) => DropdownMenuItem(value: year, child: Text(year.toString()))).toList(),
                            onChanged: (value) => setState(() => selectedYear = value),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),
                    if (isLoading) const Center(child: CircularProgressIndicator()),
                    if (errorMessage != null) ...[
                      Text(errorMessage!, style: const TextStyle(color: Colors.red)),
                      const SizedBox(height: 12),
                    ],
                    ElevatedButton(
                      onPressed: isLoading ? null : registerUser,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF3C7962),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text("Daftar"),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
