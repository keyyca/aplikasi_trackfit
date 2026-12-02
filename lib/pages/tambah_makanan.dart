import 'package:flutter/material.dart';
import 'detail_makanan.dart';

class TambahMakanan extends StatefulWidget {
  const TambahMakanan({super.key});

  @override
  State<TambahMakanan> createState() =>
      _TambahMakananState();
}

class _TambahMakananState extends State<TambahMakanan> {
  final TextEditingController searchController =
      TextEditingController();

  String kategoriDipilih = 'Semua';

  final Color hijau = const Color(0xFF55BFAF);
  final Color hijauMuda = const Color(0xFFB8E8DF);

  // DAFTAR MAKANAN
  final List<Map<String, dynamic>> daftarMakanan = [
    {
      'nama': 'Nasi Putih',
      'kalori': 175,
      'takaran': '100 g',
      'emoji': '🍚',
      'kategori': 'Makanan Utama',
    },
    {
      'nama': 'Ayam Goreng',
      'kalori': 260,
      'takaran': '100 g',
      'emoji': '🍗',
      'kategori': 'Makanan Utama',
    },
    {
      'nama': 'Telur',
      'kalori': 78,
      'takaran': '1 butir',
      'emoji': '🥚',
      'kategori': 'Makanan Utama',
    },
    {
      'nama': 'Pisang',
      'kalori': 105,
      'takaran': '100 g',
      'emoji': '🍌',
      'kategori': 'Sayur & Buah',
    },
    {
      'nama': 'Tahu',
      'kalori': 76,
      'takaran': '100 g',
      'emoji': '🧈',
      'kategori': 'Makanan Utama',
    },
    {
      'nama': 'Tempe',
      'kalori': 76,
      'takaran': '100 g',
      'emoji': '🍘',
      'kategori': 'Makanan Utama',
    },
  ];

  // FILTER PENCARIAN DAN KATEGORI
  List<Map<String, dynamic>> get makananDitampilkan {
    return daftarMakanan.where((makanan) {
      final cocokKategori =
          kategoriDipilih == 'Semua' ||
          makanan['kategori'] == kategoriDipilih;

      final cocokPencarian =
          (makanan['nama'] as String)
              .toLowerCase()
              .contains(
                searchController.text.toLowerCase(),
              );

      return cocokKategori && cocokPencarian;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // AKSI TAMBAH MAKANAN
Future<void> tambahMakanan(Map<String, dynamic> makanan) async {
  // Membuka halaman Detail Makanan
  final hasil = await Navigator.push<Map<String, dynamic>>(
    context,
    MaterialPageRoute(
      builder: (context) => DetailMakanan(
        makanan: makanan,
      ),
    ),
  );

  // Jika pengguna menekan Tambah Ke Diary
  if (hasil != null && mounted) {
    Navigator.pop(context, hasil);
  }
}

  // TOMBOL KATEGORI
  Widget tombolKategori(String nama) {
    final bool aktif = kategoriDipilih == nama;

    return GestureDetector(
      onTap: () {
        setState(() {
          kategoriDipilih = nama;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: aktif
              ? hijauMuda
              : const Color(0xFFF2F7F7),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          nama,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 9,
            color: const Color(0xFF263238),
            fontWeight: aktif
                ? FontWeight.w600
                : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  // KARTU MAKANAN
  Widget kartuMakanan(Map<String, dynamic> makanan) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFD0EDE8),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [

          // GAMBAR MAKANAN SEMENTARA
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Text(
              makanan['emoji'] as String,
              style: const TextStyle(
                fontSize: 30,
              ),
            ),
          ),

          const SizedBox(width: 12),

          // INFORMASI MAKANAN
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                Text(
                  makanan['nama'] as String,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF263238),
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  '${makanan['kalori']} kcal  •  ${makanan['takaran']}',
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 9,
                    color: Color(0xFF455A64),
                  ),
                ),
              ],
            ),
          ),

          // TOMBOL TAMBAH
          IconButton(
            onPressed: () {
              tambahMakanan(makanan);
            },
            icon: Icon(
              Icons.add,
              color: hijau,
              size: 23,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [

            // HEADER
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 10,
              ),
              child: Row(
                children: [

                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(
                      Icons.arrow_back,
                      size: 21,
                      color: Color(0xFF263238),
                    ),
                  ),

                  const Expanded(
                    child: Center(
                      child: Text(
                        'Tambah Makanan',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF18212B),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 21),
                ],
              ),
            ),

            // KOLOM PENCARIAN
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 25,
              ),
              child: SizedBox(
                height: 38,
                child: TextField(
                  controller: searchController,

                  onChanged: (value) {
                    setState(() {});
                  },

                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11,
                  ),

                  decoration: InputDecoration(
                    hintText: 'Cari Makanan...',

                    hintStyle: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11,
                      color: Color(0xFF9299A3),
                    ),

                    prefixIcon: const Icon(
                      Icons.search,
                      size: 18,
                      color: Color(0xFF59636F),
                    ),

                    suffixIcon: IconButton(
                      onPressed: () {
                        searchController.clear();
                        setState(() {});
                      },
                      icon: const Icon(
                        Icons.close,
                        size: 16,
                        color: Color(0xFF9299A3),
                      ),
                    ),

                    contentPadding:
                        const EdgeInsets.symmetric(
                      vertical: 8,
                    ),

                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: hijau,
                      ),
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: hijau,
                      ),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: hijau,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // FILTER KATEGORI
            SizedBox(
              height: 34,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                ),
                children: [

                  tombolKategori('Semua'),

                  const SizedBox(width: 7),

                  tombolKategori('Makanan Utama'),

                  const SizedBox(width: 7),

                  tombolKategori('Sayur & Buah'),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // LABEL REKOMENDASI
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 29,
              ),
              child: Row(
                children: [

                  const Text(
                    'Rekomendasi',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10,
                      color: Color(0xFF9299A3),
                    ),
                  ),

                  const SizedBox(width: 5),

                  Icon(
                    Icons.keyboard_arrow_down,
                    size: 15,
                    color: Colors.blueGrey.shade300,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 7),

            // DAFTAR MAKANAN
            Expanded(
              child: makananDitampilkan.isEmpty

                  ? const Center(
                      child: Text(
                        'Makanan tidak ditemukan',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11,
                          color: Color(0xFF9299A3),
                        ),
                      ),
                    )

                  : ListView.builder(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 25,
                      ),

                      itemCount:
                          makananDitampilkan.length,

                      itemBuilder: (context, index) {
                        return kartuMakanan(
                          makananDitampilkan[index],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}