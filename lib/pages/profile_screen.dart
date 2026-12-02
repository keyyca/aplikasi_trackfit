import 'package:flutter/material.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  final String nama;
  final double tinggi;
  final double berat;
  final String gender;
  final DateTime tanggalLahir;
  final String target;
  final double targetKalori;

  const ProfileScreen({
    super.key,
    required this.nama,
    required this.tinggi,
    required this.berat,
    required this.gender,
    required this.tanggalLahir,
    required this.target,
    required this.targetKalori,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}
  class _ProfileScreenState extends State<ProfileScreen> {
  final Color hijau = const Color(0xFF55BFAF);

  late Map<String, String> dataProfil;
  @override
  void initState() {
    super.initState();

    dataProfil = {
      'nama': widget.nama,
      'berat': widget.berat.round().toString(),
      'tinggi': widget.tinggi.round().toString(),
      'targetBerat': '-',
      'targetKalori': widget.targetKalori.round().toString(),
    };
  }

Future<void> bukaEditProfil() async {
  final hasil = await Navigator.push<Map<String, String>>(
    context,
    MaterialPageRoute(
      builder: (context) => EditProfileScreen(
        dataProfil: dataProfil,
      ),
    ),
  );

  if (hasil != null) {
    setState(() {
      dataProfil = hasil;
    });
  }
}

  void tampilkanPesan(BuildContext context, String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(pesan)),
    );
  }

  // Baris informasi profil
  Widget barisInfo(
    IconData ikon,
    String judul,
    String nilai, {
    bool adaPanah = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(
            ikon,
            size: 18,
            color: const Color(0xFF65727D),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  judul,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10,
                    color: Color(0xFF65727D),
                  ),
                ),
                Text(
                  nilai,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF263238),
                  ),
                ),
              ],
            ),
          ),
          if (adaPanah)
            const Icon(
              Icons.chevron_right,
              size: 19,
              color: Color(0xFF9299A3),
            ),
        ],
      ),
    );
  }

  // Menu informasi akun
  Widget menuAkun(
    BuildContext context,
    IconData ikon,
    String judul,
  ) {
    return InkWell(
      onTap: () {
        tampilkanPesan(
          context,
          'Menu $judul belum tersedia.',
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 14,
        ),
        child: Row(
          children: [
            Icon(
              ikon,
              size: 17,
              color: const Color(0xFF263238),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Text(
                judul,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11,
                  color: Color(0xFF65727D),
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              size: 18,
              color: Color(0xFF9299A3),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),

      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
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
                      'Profil',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF263238),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      tampilkanPesan(
                        context,
                        'Fitur keluar belum tersedia.',
                      );
                    },
                    icon: const Icon(
                      Icons.logout,
                      size: 19,
                    ),
                  ),
                ],
              ),
            ),

            // Konten profil
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                child: Column(
                  children: [
                    // Foto profil
                    CircleAvatar(
                      radius: 35,
                      backgroundColor: const Color(0xFFCFEEE9),
                      child: Icon(
                        Icons.person,
                        size: 42,
                        color: hijau,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      dataProfil['nama']!,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF263238),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Informasi tubuh dan target
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Column(
                        children: [
                          barisInfo(
                            Icons.person_outline,
                            'Berat Badan',
                            '${dataProfil['berat']} kg',
                          ),
                          const Divider(height: 1),
                          barisInfo(
                            Icons.favorite_border,
                            'Tinggi Badan',
                            '${dataProfil['tinggi']} cm',
                          ),
                          const Divider(height: 1),
                          barisInfo(
                            Icons.settings_outlined,
                            'Target Kalori Harian',
                            '${dataProfil['targetKalori']} kcal',
                            adaPanah: true,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Tombol edit profil
                    SizedBox(
                      width: double.infinity,
                      height: 39,
                      child: ElevatedButton(
                        onPressed: bukaEditProfil,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF9DDCD2),
                          foregroundColor: const Color(0xFF263238),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        child: const Text(
                          'Edit Profil',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Informasi akun
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Informasi Akun',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF65727D),
                        ),
                      ),
                    ),

                    const SizedBox(height: 7),

                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Column(
                        children: [
                          menuAkun(
                            context,
                            Icons.notifications_none,
                            'Notifikasi',
                          ),
                          const Divider(height: 1),
                          menuAkun(
                            context,
                            Icons.info_outline,
                            'Tentang Aplikasi',
                          ),
                        ],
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

      // Navigasi bawah
      bottomNavigationBar: SafeArea(
        child: SizedBox(
          height: 65,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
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
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 12,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      tombolBawah(
                        context,
                        Icons.home_outlined,
                        'Beranda',
                      ),
                      tombolBawah(
                        context,
                        Icons.bar_chart,
                        'Statistik',
                      ),
                      const SizedBox(width: 45),
                      tombolBawah(
                        context,
                        Icons.access_time,
                        'Riwayat',
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.person_outline,
                          size: 22,
                          color: hijau,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Tombol tambah makanan
              Positioned(
                top: -10,
                child: GestureDetector(
                  onTap: () {
                    tampilkanPesan(
                      context,
                      'Menu tambah makanan belum tersedia.',
                    );
                  },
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

  // Tombol navigasi bawah
  Widget tombolBawah(
    BuildContext context,
    IconData ikon,
    String nama,
  ) {
    return IconButton(
      onPressed: () {
        if (nama.toLowerCase() == 'beranda') {
          Navigator.pop(context);
        } else {
          tampilkanPesan(
            context,
            'Menu $nama belum dihubungkan',
          );
        }
      },
      icon: Icon(
        ikon,
        size: 22,
        color: const Color(0xFF77808D),
      ),
    );
  }
}