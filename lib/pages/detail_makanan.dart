
import 'package:flutter/material.dart';

class DetailMakanan extends StatefulWidget {
  final Map<String, dynamic> makanan;

  const DetailMakanan({
    super.key,
    required this.makanan,
  });

  @override
  State<DetailMakanan> createState() => _DetailMakananState();
}

class _DetailMakananState extends State<DetailMakanan> {
  int jumlah = 100;

  final Color hijau = const Color(0xFF55BFAF);
  final Color hijauMuda = const Color(0xFFB8E8DF);

  // Menghitung kalori berdasarkan jumlah porsi.
  int get totalKalori {
    final kaloriDasar = widget.makanan['kalori'] as int;
    return (kaloriDasar * jumlah / 100).round();
  }

  String formatNutrisi(double nilai) {
    return (nilai * jumlah / 100)
        .toStringAsFixed(1)
        .replaceAll('.', ',');
  }

  @override
  Widget build(BuildContext context) {
    final nama = widget.makanan['nama'] as String;
    final emoji = widget.makanan['emoji'] as String;

    // Nilai nutrisi contoh per 100 gram.
    // Nantinya bisa disesuaikan dengan database makanan.
    final Map<String, List<double>> nutrisiMakanan = {
      'Nasi Putih': [3.6, 39.8, 0.3],
      'Ayam Goreng': [25.0, 8.0, 15.0],
      'Telur': [6.3, 0.6, 5.3],
      'Pisang': [1.1, 27.0, 0.3],
      'Tahu': [8.1, 1.9, 4.8],
      'Tempe': [20.0, 7.6, 8.0],
    };

    final nutrisi = nutrisiMakanan[nama] ?? [0.0, 0.0, 0.0];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back, size: 22),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        'Detail Makanan',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 22),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),

                    // GAMBAR MAKANAN
                    Center(
                      child: Container(
                        width: 110,
                        height: 110,
                        decoration: BoxDecoration(
                          color: hijauMuda.withValues(alpha: 0.65),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          emoji,
                          style: const TextStyle(fontSize: 60),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // NAMA MAKANAN
                    Text(
                      nama,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      '${widget.makanan['kalori']} kcal / 100 g',
                      style: const TextStyle(fontSize: 12),
                    ),

                    const SizedBox(height: 17),

                    // INFORMASI NUTRISI
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEDF7F5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          barisNutrisi(
                            Icons.fitness_center,
                            'Protein',
                            nutrisi[0],
                          ),
                          const Divider(height: 1),
                          barisNutrisi(
                            Icons.lunch_dining,
                            'Karbohidrat',
                            nutrisi[1],
                          ),
                          const Divider(height: 1),
                          barisNutrisi(
                            Icons.water_drop_outlined,
                            'Lemak',
                            nutrisi[2],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // JUMLAH PORSI
                    const Text(
                      'Jumlah',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEDF7F5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () {
                              setState(() {
                                if (jumlah > 10) {
                                  jumlah -= 10;
                                }
                              });
                            },
                            icon: const Icon(Icons.remove, size: 18),
                          ),

                          Text(
                            '$jumlah g',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          IconButton(
                            onPressed: () {
                              setState(() {
                                jumlah += 10;
                              });
                            },
                            icon: const Icon(Icons.add, size: 18),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // TOTAL KALORI
                    Center(
                      child: Text(
                        'Total: $totalKalori kcal',
                        style: TextStyle(
                          color: hijau,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // TOMBOL TAMBAH KE DIARY
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          final makananDipilih = {
                            ...widget.makanan,
                            'porsi': '$jumlah g',
                            'jumlah': jumlah,
                            'kalori': totalKalori,
                            'protein': nutrisi[0] * jumlah / 100,
                            'karbohidrat': nutrisi[1] * jumlah / 100,
                            'lemak': nutrisi[2] * jumlah / 100,
                          };

                          Navigator.pop(
                            context,
                            makananDipilih,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: hijauMuda,
                          foregroundColor: Colors.black,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        child: const Text(
                          'Tambah Ke Diary',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET BARIS NUTRISI
  Widget barisNutrisi(
    IconData ikon,
    String nama,
    double nilai,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(ikon, size: 17),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              nama,
              style: const TextStyle(fontSize: 12),
            ),
          ),
          Text(
            '${formatNutrisi(nilai)} g',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}