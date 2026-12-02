import 'package:flutter/material.dart';

class RiwayatMakanan extends StatefulWidget {
  final List<Map<String, dynamic>> daftarMakanan;

  const RiwayatMakanan({
    super.key,
    required this.daftarMakanan,
  });

  @override
  State<RiwayatMakanan> createState() => _RiwayatMakananState();
}

class _RiwayatMakananState extends State<RiwayatMakanan> {
  final Color hijau = const Color(0xFF55BFAF);
  final Color hijauMuda = const Color(0xFFB8E8DF);

  DateTime tanggalDipilih = DateTime.now();

  String kategoriDipilih = 'Semua';

  final List<String> kategori = [
    'Semua',
    'Makanan Utama',
    'Sayur & Buah',
  ];

  // Mengambil kategori makanan yang benar-benar tersedia
  List<String> get daftarKategori {
    if (kategoriDipilih != 'Semua') {
      return [kategoriDipilih];
    }

    return kategori.skip(1).toList();
  }

  // Menghitung total kalori berdasarkan kategori
  int totalKalori(String namaKategori) {
    return widget.daftarMakanan
        .where((makanan) => makanan['kategori'] == namaKategori)
        .fold<int>(
          0,
          (total, makanan) =>
              total + (makanan['kalori'] as int),
        );
  }

  Future<void> pilihTanggal() async {
    final tanggal = await showDatePicker(
      context: context,
      initialDate: tanggalDipilih,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (tanggal != null) {
      setState(() {
        tanggalDipilih = tanggal;
      });
    }
  }

  String formatTanggal(DateTime tanggal) {
    const namaBulan = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];

    const namaHari = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu',
    ];

    return '${namaHari[tanggal.weekday - 1]}, '
        '${tanggal.day} ${namaBulan[tanggal.month - 1]} ${tanggal.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 14,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back, size: 20),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        'Riwayat Makanan',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                ],
              ),
            ),

            // Tanggal
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: GestureDetector(
                onTap: pilihTanggal,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: hijauMuda),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          formatTanggal(tanggalDipilih),
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      Icon(
                        Icons.calendar_month,
                        color: hijau,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Filter kategori
            SizedBox(
              height: 35,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 22),
                children: kategori.map((item) {
                  final aktif = kategoriDipilih == item;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        kategoriDipilih = item;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: aktif
                            ? hijauMuda
                            : const Color(0xFFF1F4F3),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        item,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 12),

            // Daftar makanan yang benar-benar ditambahkan
            Expanded(
              child: widget.daftarMakanan.isEmpty
                  ? const Center(
                      child: Text(
                        'Belum ada makanan yang ditambahkan.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blueGrey,
                        ),
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                      ),
                      children: daftarKategori.map((namaKategori) {
                        final makananKategori =
                            widget.daftarMakanan.where(
                          (makanan) =>
                              makanan['kategori'] == namaKategori,
                        ).toList();

                        if (makananKategori.isEmpty) {
                          return const SizedBox.shrink();
                        }

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEDF7F5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              // Judul kategori dan total kalori
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    namaKategori,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    '${totalKalori(namaKategori)} kcal',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 8),

                              // Item makanan
                              ...makananKategori.map((makanan) {
                                return Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: 8,
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 42,
                                        height: 42,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        alignment: Alignment.center,
                                        child: Text(
                                          makanan['emoji'] ?? '🍽️',
                                          style: const TextStyle(
                                            fontSize: 23,
                                          ),
                                        ),
                                      ),

                                      const SizedBox(width: 10),

                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              makanan['nama'] ?? '',
                                              style: const TextStyle(
                                                fontSize: 11,
                                                fontWeight:
                                                    FontWeight.w600,
                                              ),
                                            ),
                                            const SizedBox(height: 3),
                                            Text(
                                              makanan['porsi'] ?? '',
                                              style: const TextStyle(
                                                fontSize: 10,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      Text(
                                        '${makanan['kalori']} kcal',
                                        style: const TextStyle(
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
            ),

            // Navigasi bawah
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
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
                    icon: Icon(
                      Icons.home_outlined,
                      size: 21,
                      color: Colors.blueGrey,
                    ),
                  ),
                  ikonNavigasi(Icons.bar_chart),
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: hijauMuda,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add, size: 25),
                  ),
                  ikonNavigasi(Icons.access_time, aktif: true),
                  ikonNavigasi(Icons.person_outline),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget ikonNavigasi(IconData ikon, {bool aktif = false}) {
    return Icon(
      ikon,
      size: 21,
      color: aktif ? hijau : Colors.blueGrey,
    );
  }
}