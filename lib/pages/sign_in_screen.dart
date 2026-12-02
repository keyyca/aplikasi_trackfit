
import 'package:flutter/material.dart';
import 'pengisian_data_diri_1.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _isPasswordVisible = false;
  final TextEditingController namaController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override dispose() {
    namaController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 27),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 15),

              // Tombol X
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(
                  Icons.close,
                  size: 22,
                  color: Color(0xFF263238),
                ),
              ),

              const SizedBox(height: 22),

              // Judul Sign In
              const Text(
                'Sign In',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 23,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF18212B),
                ),
              ),

              const SizedBox(height: 3),

              // Subjudul
              const Text(
                'Ayo buat akun TrackFit mu',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  color: Color(0xFF9299A3),
                ),
              ),

              const SizedBox(height: 14),

              // Input Nama
              TextField(
                controller: namaController,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                ),
                decoration: InputDecoration(
                  hintText: 'Nama',
                  hintStyle: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    color: Color(0xFFA7ADB5),
                  ),
                  prefixIcon: const Icon(
                    Icons.person_outline,
                    size: 19,
                    color: Color(0xFF9CA3AD),
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF7F8FA),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 15,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 9),

              // Input Kata Sandi
              TextField(
                controller: passwordController,
                obscureText: !_isPasswordVisible,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                ),
                decoration: InputDecoration(
                  hintText: 'Kata Sandi',
                  hintStyle: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    color: Color(0xFFA7ADB5),
                  ),
                  prefixIcon: const Icon(
                    Icons.lock_outline,
                    size: 19,
                    color: Color(0xFF9CA3AD),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      size: 18,
                      color: const Color(0xFF9CA3AD),
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible =
                            !_isPasswordVisible;
                      });
                    },
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF7F8FA),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 15,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Tombol Sign In
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    if (namaController.text.trim().isEmpty || passwordController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Nama dan kata sandi wajib diisi!'
                          ),
                        ),
                      );

                      return;
                    }
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PengisianDataDiri1(
                          nama: namaController.text.trim(),
                        ),
                      ),
                    );
                    // Proses login dibuat nanti
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB8E8DF),
                    foregroundColor: const Color(0xFF45AFA1),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Sign in',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}