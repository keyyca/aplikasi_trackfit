import 'package:flutter/material.dart';
import 'hasil_perhitungan.dart';

class PengisianDataDiri4 extends StatefulWidget {
  final String nama;
  final double tinggi;
  final double berat;
  final String gender;
  final DateTime tanggalLahir;

  const PengisianDataDiri4({
    super.key,
    required this.nama,
    required this.tinggi,
    required this.berat,
    required this.gender,
    required this.tanggalLahir,
  });

  @override
  State<PengisianDataDiri4> createState() =>
      _PengisianDataDiri4State();
}

class _PengisianDataDiri4State
    extends State<PengisianDataDiri4> {

  String? targetDipilih = 'Menurunkan Berat Badan';

  final Color hijau = const Color(0xFF55BFAF);

  Widget pilihanTarget(String judul, IconData ikon) {
    final bool terpilih = targetDipilih == judul;

    return GestureDetector(
      onTap: () {
        setState(() {
          targetDipilih = judul;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 17,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F8FA),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: terpilih
                ? const Color(0xFFB8E8DF)
                : const Color(0xFFF7F8FA),
          ),
        ),
        child: Row(
          children: [
            Icon(
              ikon,
              size: 17,
              color: const Color(0xFF59636F),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Text(
                judul,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10,
                  color: Color(0xFF263238),
                ),
              ),
            ),

            Icon(
              terpilih
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              size: 17,
              color: terpilih
                  ? hijau
                  : const Color(0xFFB9C0C8),
            ),
          ],
        ),
      ),
    );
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

              // Bagian atas
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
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

              // Judul
              const Center(
                child: Text(
                  'Ceritakan tentang dirimu',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF18212B),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              const Center(
                child: Text(
                  'Sekarang, pilih targetmu agar kami\n'
                  'dapat membantu.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10,
                    color: Color(0xFF9299A3),
                    height: 1.5,
                  ),
                ),
              ),

              const SizedBox(height: 35),

              // Pilihan target
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F8FA),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    pilihanTarget(
                      'Menurunkan Berat Badan',
                      Icons.person_outline,
                    ),

                    const Divider(
                      height: 1,
                      color: Color(0xFFE9ECEF),
                    ),

                    pilihanTarget(
                      'Menjaga Berat Badan',
                      Icons.favorite_border,
                    ),

                    const Divider(
                      height: 1,
                      color: Color(0xFFE9ECEF),
                    ),

                    pilihanTarget(
                      'Menaikkan Berat Badan',
                      Icons.monitor_weight_outlined,
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Tombol lanjut
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    if (targetDipilih == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Silakan pilih target terlebih dahulu.',
                          ),
                        ),
                      );
                      return;
                    }

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HasilPerhitungan(
                          nama: widget.nama,
                          tinggi: widget.tinggi,
                          berat: widget.berat,
                          gender: widget.gender,
                          tanggalLahir: widget.tanggalLahir,
                          target: targetDipilih!,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB8E8DF),
                    foregroundColor: hijau,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Lanjut',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 45),

              // Indikator halaman
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: index == 3
                          ? hijau
                          : const Color(0xFFD5D9DF),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}