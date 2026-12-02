import 'package:flutter/material.dart';
import 'tantangan_hari_ini.dart';

class HasilPerhitungan extends StatelessWidget {
  final String nama;
  final double tinggi;
  final double berat;
  final String gender;
  final DateTime tanggalLahir;
  final String target;

  const HasilPerhitungan({
    super.key,
    required this.nama,
    required this.tinggi,
    required this.berat,
    required this.gender,
    required this.tanggalLahir,
    required this.target,
  });

  // Menghitung usia
  int get usia {
    final sekarang = DateTime.now();

    int hasilUsia = sekarang.year - tanggalLahir.year;

    if (sekarang.month < tanggalLahir.month ||
        (sekarang.month == tanggalLahir.month &&
            sekarang.day < tanggalLahir.day)) {
      hasilUsia--;
    }

    return hasilUsia;
  }

  // Menghitung BMR
  double get bmr {
    final hasil =
        (10 * berat) + (6.25 * tinggi) - (5 * usia);

    if (gender == 'Laki-laki') {
      return hasil + 5;
    } else {
      return hasil - 161;
    }
  }

  // Menghitung TDEE
  double get tdee {
    return bmr * 1.375;
  }

  // Menghitung kalori berdasarkan target
  double get kaloriHarian {
    if (target == 'Menurunkan Berat Badan') {
      return tdee - 250;
    } else if (target == 'Menaikkan Berat Badan') {
      return tdee + 250;
    } else {
      return tdee;
    }
  }

  // Format angka
  String formatKalori(double angka) {
    final nilai = angka.round().toString();

    return nilai.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );
  }

  @override
  Widget build(BuildContext context) {
    const warnaMint = Color(0xFF55BFAF);

    final bool usiaDewasa = usia >= 19;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [

              // Bagian atas
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back),
                  ),

                  const SizedBox(width: 8),

                  const Text(
                    'Mari kita saling mengenal',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Judul
              const Text(
                'Hasil perhitungan',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF263238),
                ),
              ),

              const SizedBox(height: 18),

              // Ikon berhasil
              Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: warnaMint,
                    width: 4,
                  ),
                ),
                child: const Icon(
                  Icons.check,
                  color: warnaMint,
                  size: 48,
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Data mu berhasil di hitung',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF263238),
                ),
              ),

              const SizedBox(height: 14),

              const Text(
                'Kebutuhan kalori harian mu',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 4),

              // Hasil kalori
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    usiaDewasa
                        ? formatKalori(kaloriHarian)
                        : '-',
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: warnaMint,
                    ),
                  ),

                  const SizedBox(width: 5),

                  const Padding(
                    padding: EdgeInsets.only(bottom: 7),
                    child: Text(
                      'kcal',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 4),

              Text(
                'Target ${target.toLowerCase()}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 22),

              // Penjelasan
              Text(
                usiaDewasa
                    ? 'Ini merupakan estimasi kebutuhan kalori '
                        'harian berdasarkan data tubuhmu dengan '
                        'asumsi aktivitas ringan. Mulai sekarang '
                        'kamu bisa mencatat makanan untuk '
                        'memantau asupan kalori.'
                    : 'Perhitungan target kalori pada aplikasi '
                        'ini ditujukan untuk pengguna berusia '
                        '19 tahun ke atas. Untuk usia di bawah '
                        '19 tahun, konsultasikan kebutuhan '
                        'kalori dengan tenaga kesehatan.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.6,
                  color: Colors.black54,
                ),
              ),

              const Spacer(),

              // Tombol mulai catat makanan
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {

                    // Validasi usia
                    if (!usiaDewasa) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Perhitungan kalori belum tersedia '
                            'untuk usia di bawah 19 tahun.',
                          ),
                        ),
                      );

                      return;
                    }

                    // Navigasi ke halaman 6
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TantanganHariIni(
                          nama: nama,
                          targetKalori: kaloriHarian,
                          tinggi: tinggi,
                          berat: berat,
                          gender: gender,
                          tanggalLahir: tanggalLahir,
                          target: target,
                        ),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFCAECE6),
                    foregroundColor: const Color(0xFF263238),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  child: const Text(
                    'Mulai catat makanan',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // Indikator halaman
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: index == 4
                          ? warnaMint
                          : const Color(0xFFD5DCE0),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}