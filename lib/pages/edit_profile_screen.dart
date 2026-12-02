
import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  final Map<String, String> dataProfil;

  const EditProfileScreen({
    super.key,
    required this.dataProfil,
  });

  @override
  State<EditProfileScreen> createState() =>
      _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final Color hijau = const Color(0xFF55BFAF);

  late TextEditingController namaController;
  late TextEditingController beratController;
  late TextEditingController tinggiController;
  late TextEditingController targetKaloriController;

  @override
  void initState() {
    super.initState();

    namaController = TextEditingController(
      text: widget.dataProfil['nama'],
    );

    beratController = TextEditingController(
      text: widget.dataProfil['berat'],
    );

    tinggiController = TextEditingController(
      text: widget.dataProfil['tinggi'],
    );

    targetKaloriController = TextEditingController(
      text: widget.dataProfil['targetKalori'],
    );
  }

  @override
  void dispose() {
    namaController.dispose();
    beratController.dispose();
    tinggiController.dispose();
    targetKaloriController.dispose();
    super.dispose();
  }

  Widget inputProfil(
    String judul,
    TextEditingController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          judul,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11,
            color: Color(0xFF65727D),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 15),
      ],
    );
  }

  void simpanProfil() {
    if (namaController.text.trim().isEmpty ||
        beratController.text.trim().isEmpty ||
        tinggiController.text.trim().isEmpty ||
        targetKaloriController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua data wajib diisi.'),
        ),
      );
      return;
    }

    Navigator.pop(context, {
      'nama': namaController.text,
      'berat': beratController.text,
      'tinggi': tinggiController.text,
      'targetKalori': targetKaloriController.text,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF263238),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Edit Profil',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            inputProfil('Nama', namaController),
            inputProfil('Berat Badan (kg)', beratController),
            inputProfil('Tinggi Badan (cm)', tinggiController),
            inputProfil(
              'Target Kalori Harian (kcal)',
              targetKaloriController,
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              height: 43,
              child: ElevatedButton(
                onPressed: simpanProfil,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF9DDCD2),
                  foregroundColor: const Color(0xFF263238),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Text(
                  'Simpan Perubahan',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}