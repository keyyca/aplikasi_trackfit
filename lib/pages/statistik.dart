
import 'package:flutter/material.dart';

class Statistik extends StatefulWidget {
  final double targetKalori;
  final List<Map<String, dynamic>> daftarMakanan;

  const Statistik({
    super.key,
    required this.targetKalori,
    required this.daftarMakanan,
  });

  @override
  State<Statistik> createState() => _StatistikState();
}

class _StatistikState extends State<Statistik> {
  final Color hijau = const Color(0xFF55BFAF);
  final Color hijauMuda = const Color(0xFFB8E8DF);

  // Menghitung total nutrisi dari makanan yang dipilih.
  double totalNutrisi(String namaNutrisi) {
    return widget.daftarMakanan.fold(
      0.0,
      (total, makanan) {
        final nilai = makanan[namaNutrisi];

        return total + (nilai is num ? nilai.toDouble() : 0.0);
      },
    );
  }

  // Total kalori yang dikonsumsi.
  int get kaloriTerkonsumsi {
    return totalNutrisi('kalori').round();
  }

  // Target kalori.
  int get targetKalori {
    return widget.targetKalori.round();
  }

  // Persentase kalori yang dikonsumsi.
  double get progressKalori {
    if (targetKalori <= 0) return 0;

    return (kaloriTerkonsumsi / targetKalori)
        .clamp(0.0, 1.0)
        .toDouble();
  }

  // Total karbohidrat, protein, dan lemak.
  double get totalKarbohidrat => totalNutrisi('karbohidrat');

  double get totalProtein => totalNutrisi('protein');

  double get totalLemak => totalNutrisi('lemak');

  // Menghitung persentase makronutrien berdasarkan kalorinya.
  double persentaseMakro(double nilai, double kaloriPerGram) {
    final totalKaloriMakro =
        (totalKarbohidrat * 4) +
        (totalProtein * 4) +
        (totalLemak * 9);

    if (totalKaloriMakro <= 0) return 0;

    return ((nilai * kaloriPerGram) / totalKaloriMakro)
        .clamp(0.0, 1.0)
        .toDouble();
  }

  String formatAngka(int angka) {
    return angka.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );
  }

  String formatGram(double angka) {
    return angka.toStringAsFixed(1);
  }

  @override
  Widget build(BuildContext context) {
    final hariIni = DateTime.now().weekday - 1;

    final daftarHari = [
      'Sen',
      'Sel',
      'Rab',
      'Kam',
      'Jum',
      'Sab',
      'Min',
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),

      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back,
                      size: 21,
                    ),
                  ),

                  const Expanded(
                    child: Text(
                      'Statistik',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF263238),
                      ),
                    ),
                  ),

                  const SizedBox(width: 45),
                ],
              ),
            ),

            // KONTEN STATISTIK
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // KARTU KALORI HARIAN
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEDF7F5),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Kalori Harian',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11,
                              color: Color(0xFF65727D),
                            ),
                          ),

                          const SizedBox(height: 4),

                          Row(
                            children: [
                              Text(
                                '${formatAngka(kaloriTerkonsumsi)} / '
                                '${formatAngka(targetKalori)} kcal',
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF53616D),
                                ),
                              ),

                              const Spacer(),

                              Text(
                                '${(progressKalori * 100).round()}%',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: hijau,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          // GRAFIK KALORI
                          SizedBox(
                            height: 145,
                            child: Row(
                              crossAxisAlignment:
                                  CrossAxisAlignment.stretch,
                              children: [
                                const Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.end,
                                  children: [
                                    Text('2.000',
                                        style: TextStyle(fontSize: 7)),
                                    Text('1.500',
                                        style: TextStyle(fontSize: 7)),
                                    Text('1.000',
                                        style: TextStyle(fontSize: 7)),
                                    Text('500',
                                        style: TextStyle(fontSize: 7)),
                                    Text('0',
                                        style: TextStyle(fontSize: 7)),
                                  ],
                                ),

                                const SizedBox(width: 7),

                                Expanded(
                                  child: Column(
                                    children: [
                                      Expanded(
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: List.generate(7, (index) {
                                            // Data yang tersedia saat ini
                                            // hanya untuk hari ini.
                                            final nilaiKalori =
                                                index == hariIni
                                                    ? kaloriTerkonsumsi
                                                    : 0;

                                            final tinggi =
                                                (nilaiKalori / 2000)
                                                    .clamp(0.0, 1.0) *
                                                    100;

                                            return Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                Container(
                                                  width: 14,
                                                  height: tinggi.toDouble(),
                                                  decoration: BoxDecoration(
                                                    color: hijau,
                                                    borderRadius:
                                                        BorderRadius.circular(5),
                                                  ),
                                                ),

                                                const SizedBox(height: 5),

                                                Text(
                                                  daftarHari[index],
                                                  style: const TextStyle(
                                                    fontSize: 8,
                                                    color: Color(0xFF65727D),
                                                  ),
                                                ),
                                              ],
                                            );
                                          }),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 5),

                          const Text(
                            '* Grafik menampilkan data yang tercatat hari ini.',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 8,
                              color: Color(0xFF9299A3),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // MAKRONUTRIEN
                    const Text(
                      'Makronutrien',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF263238),
                      ),
                    ),

                    const SizedBox(height: 9),

                    Row(
                      children: [
                        Expanded(
                          child: kartuNutrisi(
                            'Karbohidrat',
                            totalKarbohidrat,
                            persentaseMakro(totalKarbohidrat, 4),
                            const Color(0xFFEA65B1),
                          ),
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: kartuNutrisi(
                            'Protein',
                            totalProtein,
                            persentaseMakro(totalProtein, 4),
                            const Color(0xFFFFB84D),
                          ),
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: kartuNutrisi(
                            'Lemak',
                            totalLemak,
                            persentaseMakro(totalLemak, 9),
                            const Color(0xFF42A5F5),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // NAVIGASI BAWAH
            Container(
              height: 55,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.home_outlined,
                      size: 21,
                      color: Color(0xFF77808D),
                    ),
                  ),
                  ikonNavigasi(Icons.bar_chart, aktif: true),

                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: hijauMuda,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.add,
                      size: 24,
                    ),
                  ),

                  ikonNavigasi(Icons.access_time),
                  ikonNavigasi(Icons.person_outline),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // KARTU NUTRISI
  Widget kartuNutrisi(
    String nama,
    double jumlah,
    double nilai,
    Color warna,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          SizedBox(
            width: 57,
            height: 57,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 57,
                  height: 57,
                  child: CircularProgressIndicator(
                    value: nilai,
                    strokeWidth: 6,
                    backgroundColor: const Color(0xFFE9ECEF),
                    valueColor:
                        AlwaysStoppedAnimation<Color>(warna),
                  ),
                ),

                Text(
                  '${(nilai * 100).round()}%',
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 7),

          Text(
            nama,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 9,
              color: Color(0xFF65727D),
            ),
          ),

          Text(
            '${formatGram(jumlah)} g',
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 9,
              color: Color(0xFF65727D),
            ),
          ),
        ],
      ),
    );
  }

  // IKON NAVIGASI
  Widget ikonNavigasi(
    IconData ikon, {
    bool aktif = false,
  }) {
    return Icon(
      ikon,
      size: 21,
      color: aktif ? hijau : const Color(0xFF77808D),
    );
  }
}
