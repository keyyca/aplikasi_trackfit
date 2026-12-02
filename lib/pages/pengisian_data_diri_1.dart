import 'package:flutter/material.dart';
import 'pengisian_data_diri_2.dart';

class PengisianDataDiri1 extends StatefulWidget {
  final String nama;

  const PengisianDataDiri1({
    super.key,
    required this.nama
  });

  @override
  State<PengisianDataDiri1> createState() => _PengisianDataDiri1State();
}

class _PengisianDataDiri1State extends State<PengisianDataDiri1> {
  final TextEditingController tinggiController =
      TextEditingController(text: '165');

  final TextEditingController beratController =
      TextEditingController(text: '65');

  double beratBadan = 65;

  @override
  void dispose() {
    tinggiController.dispose();
    beratController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 12),

              // Tombol kembali dan judul atas
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      size: 17,
                      color: Color(0xFF263238),
                    ),
                  ),

                  const SizedBox(width: 20),

                  const Text(
                    'Mari kita saling mengenal',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11,
                      color: Color(0xFF263238),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 35),

              // Judul halaman
              const Text(
                'Ceritakan tentang dirimu',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF18212B),
                ),
              ),

              const SizedBox(height: 5),

              // Deskripsi
              const Text(
                'Kami butuh informasi ini untuk\n'
                'memberikan hasil yang lebih akurat.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10,
                  color: Color(0xFF9299A3),
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 20),

              // Input tinggi badan
              TextField(
                controller: tinggiController,
                keyboardType: TextInputType.number,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                ),
                decoration: InputDecoration(
                  hintText: 'Tinggi Badan (cm)',
                  suffixText: 'cm',
                  suffixStyle: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11,
                    color: Color(0xFF9299A3),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: const BorderSide(
                      color: Color(0xFFE5E8EC),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: const BorderSide(
                      color: Color(0xFFE5E8EC),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: const BorderSide(
                      color: Color(0xFFB8E8DF),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Input berat badan
              TextField(
                controller: beratController,
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  final angka = double.tryParse(value);

                  if (angka != null && angka >= 30 && angka <= 150) {
                    setState(() {
                      beratBadan = angka;
                    });
                  }
                },
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                ),
                decoration: InputDecoration(
                  hintText: 'Berat Badan',
                  suffixText: 'kg',
                  suffixStyle: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11,
                    color: Color(0xFF9299A3),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: const BorderSide(
                      color: Color(0xFFB8E8DF),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: const BorderSide(
                      color: Color(0xFFB8E8DF),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: const BorderSide(
                      color: Color(0xFF55BFAF),
                    ),
                  ),
                ),
              ),

              const Spacer(),

              // Pemilih berat badan
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Pilih Berat Badan',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Text(
                    '${beratBadan.toStringAsFixed(0)} kg',
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11,
                      color: Color(0xFF55BFAF),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: const Color(0xFFB8E8DF),
                  inactiveTrackColor: const Color(0xFFE9EEEE),
                  thumbColor: const Color(0xFF55BFAF),
                  overlayColor: const Color(0xFFB8E8DF)
                      .withOpacity(0.2),
                  trackHeight: 3,
                ),
                child: Slider(
                  value: beratBadan.clamp(30, 150),
                  min: 30,
                  max: 150,
                  divisions: 120,
                  onChanged: (value) {
                    setState(() {
                      beratBadan = value;
                      beratController.text =
                          value.toStringAsFixed(0);
                    });
                  },
                ),
              ),

              const SizedBox(height: 12),

              // Tombol Next
              Row(
                children: [
                  const Icon(
                    Icons.circle,
                    size: 8,
                    color: Color(0xFFB8E8DF),
                  ),

                  const Spacer(),

                  TextButton(
                    onPressed: () {
                      final double? tinggi = double.tryParse(tinggiController.text);
                      final double? berat = double.tryParse(beratController.text);
                      if (tinggi == null || berat == null || tinggi <= 0 || berat < 30 || berat > 150) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Masukkan tinggi dan berat badan dengan benar.',
                            ),
                          ),
                        );
                        return;
                      }

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PengisianDataDiri2(
                            nama: widget.nama,
                            tinggi: tinggi, 
                            berat: berat,
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      'Next',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF55BFAF),
                      ),
                    ),
                  ),
                ],
              ),    
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
