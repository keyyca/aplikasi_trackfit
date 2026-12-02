import 'package:flutter/material.dart';
import 'tambah_makanan.dart';
import 'riwayat_makanan.dart';
import 'statistik.dart';
import 'profile_screen.dart';

class TantanganHariIni extends StatefulWidget {
  final String nama;
  final double targetKalori;
  final double tinggi;
  final double berat;
  final String gender;
  final DateTime tanggalLahir;
  final String target;

  const TantanganHariIni({
    super.key,
    required this.nama,
    required this.targetKalori,
    required this.tinggi,
    required this.berat,
    required this.gender,
    required this.tanggalLahir,
    required this.target,
  });

  @override
  State<TantanganHariIni> createState() =>
      _TantanganHariIniState();
}

class _TantanganHariIniState extends State<TantanganHariIni> {

  final Color hijau = const Color(0xFF55BFAF);
  final List<Map<String, dynamic>> makananHariIni = [];

  // Mengambil target kalori dari halaman sebelumnya.
  int get target => widget.targetKalori.round();

  // Menghitung seluruh kalori makanan yang ditambahkan.
  int get kaloriTerkonsumsi {
    return makananHariIni.fold(
      0,
      (total, makanan) =>
          total + (makanan['kalori'] as int),
    );
  }

  // Menghitung sisa kalori harian.
  int get sisaKalori {
    if (target <= 0) return 0;

    return (target - kaloriTerkonsumsi)
        .clamp(0, target)
        .toInt();
  }

  // Menghitung persentase progress kalori.
  double get progress {
    if (target <= 0) return 0;

    return (kaloriTerkonsumsi / target)
        .clamp(0.0, 1.0)
        .toDouble();
  }

  // Mengubah format angka, contoh 2000 menjadi 2.000.
  String formatAngka(int angka) {
    return angka.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );
  }

  void tampilkanPesan(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(pesan),
      ),
    );
  }

  Future<void> bukaTambahMakanan() async {

    // Membuka halaman Tambah Makanan.
    // Menunggu data makanan yang dikirim kembali.
    final makanan = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => const TambahMakanan(),
      ),
    );

    // Jika pengguna memilih makanan.
    if (makanan != null) {

      // Menambahkan makanan ke daftar harian.
      setState(() {
        makananHariIni.add(makanan);
      });

      // Menampilkan notifikasi berhasil.
      tampilkanPesan(
        '${makanan['nama']} berhasil ditambahkan!',
      );
    }
  }
// widget ringkasan makanan
  Widget ringkasanMakanan(
    IconData ikon,
    String nama,
    String kalori,
  ) {
    return InkWell(
      onTap: () {
        tampilkanPesan(
          'Ringkasan $nama belum tersedia.',
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 10,
        ),
        child: Row(
          children: [

            Icon(
              ikon,
              size: 19,
              color: const Color(0xFF263238),
            ),

            const SizedBox(width: 13),

            Expanded(
              child: Text(
                nama,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11,
                  color: Color(0xFF263238),
                ),
              ),
            ),

            Text(
              kalori,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 10,
                color: Color(0xFF9299A3),
              ),
            ),

            const SizedBox(width: 5),

            const Icon(
              Icons.chevron_right,
              size: 17,
              color: Color(0xFF9299A3),
            ),
          ],
        ),
      ),
    );
  }

//widget navigasi bawah
Widget tombolNavigasi(
  IconData ikon,
  String nama,
) {
  return IconButton(
    onPressed: () {
      final menu = nama.trim().toLowerCase();
      
      if (menu == 'riwayat') {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RiwayatMakanan(
              daftarMakanan: makananHariIni,
            ),
          ),
        );
      }
      // jika menu statistik ditekan
      else if (menu == 'statistik') {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Statistik(
              targetKalori: target.toDouble(),
              daftarMakanan: makananHariIni,
            ),
          ),
        );
      } 
      else if (menu == 'profil') {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProfileScreen(
              nama: widget.nama,
              tinggi: widget.tinggi,
              berat: widget.berat,
              gender: widget.gender,
              tanggalLahir: widget.tanggalLahir,
              target: widget.target,
              targetKalori: widget.targetKalori,
            ),
          ),
        );
      } else {
        tampilkanPesan(
          'Menu $nama belum tersedia.',
        );
      }
    },
    icon: Icon(
      ikon,
      size: 22,
      color: nama.trim().toLowerCase() == 'beranda' || nama.trim().toLowerCase() == 'statistik'
          ? hijau
          : const Color(0xFF77808D),
    ),
  );
}

// Tampilan halaman utama
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),

      body: SafeArea(
        child: Column(
          children: [

            //header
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
                      'Tantangan Hari Ini',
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

            // halaman konten
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // kartu A
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFCFEEE9),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          const Text(
                            'Target Kalori Harian',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13,
                              color: Color(0xFF65727D),
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          const SizedBox(height: 2),

                          // Target kalori
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [

                              Text(
                                formatAngka(target),
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 23,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF53616D),
                                ),
                              ),

                              const Padding(
                                padding: EdgeInsets.only(
                                  left: 5,
                                  bottom: 5,
                                ),
                                child: Text(
                                  'Kcal',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 11,
                                    color: Color(0xFF65727D),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 3),

                          // Kalori dikonsumsi dan tersisa
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [

                              // Sudah dikonsumsi
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 11,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                child: Column(
                                  children: [

                                    Text(
                                      formatAngka(kaloriTerkonsumsi),
                                      style: const TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 18,
                                        color: Color(0xFF53616D),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),

                                    const Text(
                                      'Sudah Dikonsumsi',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 9,
                                        color: Color(0xFF53616D),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Sisa kalori
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 13,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                child: Column(
                                  children: [

                                    Text(
                                      formatAngka(sisaKalori),
                                      style: const TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 18,
                                        color: Color(0xFF53616D),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),

                                    const Text(
                                      'Tersisa',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 9,
                                        color: Color(0xFF53616D),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 5),

                          // Lingkaran progress kalori
                          Center(
                            child: SizedBox(
                              width: 148,
                              height: 148,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [

                                  SizedBox(
                                    width: 148,
                                    height: 148,
                                    child: CircularProgressIndicator(
                                      value: progress,
                                      strokeWidth: 14,
                                      strokeCap: StrokeCap.round,
                                      backgroundColor: const Color(0xFFD1D6D8),
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        hijau,
                                      ),
                                    ),
                                  ),

                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [

                                      Text(
                                        '${(progress * 100).round()}%',
                                        style: const TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 30,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF39B6A5),
                                        ),
                                      ),

                                      const Text(
                                        'dari target harian',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 11,
                                          color: Color(0xFF53616D),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),
                    
                    // ringkasan makanan hari ini
                    const Padding(
                      padding: EdgeInsets.only(left: 12),
                      child: Text(
                        'Ringkasan makanan hari ini',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12,
                          color: Color(0xFF65727D),
                        ),
                      ),
                    ),

                    const SizedBox(height: 6),

                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Column(
                        children: makananHariIni.isEmpty

                            // Jika belum ada makanan.
                            ? [
                                const Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Text(
                                    'Belum ada makanan yang dicatat.',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10,
                                      color: Color(0xFF9299A3),
                                    ),
                                  ),
                                ),
                              ]

                            // Jika sudah ada makanan.
                            : makananHariIni.map((makanan) {
                                return ringkasanMakanan(
                                  Icons.restaurant,
                                  makanan['nama'] as String,
                                  '${makanan['kalori']} kcal',
                                );
                              }).toList(),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // tombol tambah makanan
                    SizedBox(
                      width: double.infinity,
                      height: 42,
                      child: ElevatedButton.icon(
                        onPressed: bukaTambahMakanan,
                        icon: const Icon(
                          Icons.add,
                          size: 20,
                        ),
                        label: const Text(
                          'Tambah Makanan',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF9DDCD2),
                          foregroundColor: const Color(0xFF263238),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // tombol navigasi bawah
      bottomNavigationBar: SafeArea(
        child: SizedBox(
          height: 65,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [

              // Background navigasi
              Positioned(
                left: 12,
                right: 12,
                bottom: 0,
                child: Container(
                  height: 58,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(35),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha:0.2),
                        blurRadius: 12,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [

                      tombolNavigasi(
                        Icons.home_outlined,
                        'Beranda',
                      ),

                      tombolNavigasi(
                        Icons.bar_chart,
                        'Statistik'
                      ),

                      tombolNavigasi(
                        Icons.access_time,
                        'Riwayat',
                      ),

                      tombolNavigasi(
                        Icons.person_outline,
                        'Profil',
                      ),
                    ],
                  ),
                ),
              ),

              // Tombol tambah berbentuk lingkaran
              Positioned(
                top: -10,
                child: GestureDetector(
                  onTap: bukaTambahMakanan,
                  child: Container(
                    width: 47,
                    height: 47,
                    decoration: BoxDecoration(
                      color: const Color(0xFF9DDCD2),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.add,
                      size: 27,
                      color: Colors.white,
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