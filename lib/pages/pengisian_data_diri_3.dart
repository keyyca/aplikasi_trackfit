import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'pengisian_data_diri_4.dart';

class PengisianDataDiri3 extends StatefulWidget {
  final String nama;
  final double tinggi;
  final double berat;
  final String gender;

  const PengisianDataDiri3({
    super.key,
    required this.nama,
    required this.tinggi,
    required this.berat,
    required this.gender,
    });

  @override
  State<PengisianDataDiri3> createState() =>
      _PengisianDataDiri3State();
}

class _PengisianDataDiri3State
    extends State<PengisianDataDiri3> {

  DateTime tanggalLahir = DateTime(2005, 3, 28);
  DateTime tanggalSementara = DateTime(2005, 3, 28);

  bool tampilkanPicker = true;

  final Color hijau = const Color(0xFF55BFAF);
  final Color hijauMuda = const Color(0xFFB8E8DF);

  String formatTanggal(DateTime tanggal) {
    const bulan = [
      'Januari', 'Februari', 'Maret', 'April',
      'Mei', 'Juni', 'Juli', 'Agustus',
      'September', 'Oktober', 'November', 'Desember'
    ];

    return '${tanggal.day} ${bulan[tanggal.month - 1]} ${tanggal.year}';
  }

  void bukaDatePicker() {
    setState(() {
      tanggalSementara = tanggalLahir;
      tampilkanPicker = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),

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
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 35),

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
                        'Kami butuh informasi ini untuk\n'
                        'memberikan hasil yang lebih akurat.',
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

                    // jenis kelamin halaman sebelumnya
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 15,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7F8FA),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.person_outline,
                            size: 18,
                            color: Color(0xFF59636F)
                          ),
                          const SizedBox(width: 12),
                          Text(
                            widget.gender,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12,
                              color: Color(0xFF263238),
                            ),
                          ),
                          const Spacer(),
                          const Icon(
                            Icons.keyboard_arrow_down,
                            color: Color(0xFF263238),
                          ),
                        ],
                      ),
                    ),

                    // Tanggal lahir
                    GestureDetector(
                      onTap: bukaDatePicker,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 15,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: hijau,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          formatTanggal(tanggalLahir),
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            color: Color(0xFF263238),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Panel date picker
            if (tampilkanPicker)
              Container(
                padding: const EdgeInsets.fromLTRB(15, 15, 15, 10),
                decoration: const BoxDecoration(
                  color: Color(0xFFF8F9FA),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(25),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () {
                            setState(() {
                              tampilkanPicker = false;
                            });
                          },
                          icon: Icon(
                            Icons.close,
                            size: 17,
                            color: hijau,
                          ),
                        ),

                        const Text(
                          'Tanggal lahir',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        TextButton(
                          onPressed: () {
                            setState(() {
                              tanggalLahir = tanggalSementara;
                              tampilkanPicker = false;
                            });
                          },
                          child: Text(
                            'Lanjut',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: hijau,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      height: 170,
                      child: CupertinoDatePicker(
                        mode: CupertinoDatePickerMode.date,
                        initialDateTime: tanggalLahir,
                        maximumDate: DateTime.now(),
                        minimumDate: DateTime(1940),
                        onDateTimeChanged: (value) {
                          tanggalSementara = value;
                        },
                      ),
                    ),
                  ],
                ),
              ),

            // Indikator dan tombol lanjut
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 8, 22, 15),
              child: Row(
                children: [
                  const Icon(
                    Icons.circle,
                    size: 8,
                    color: Color(0xFFB8E8DF),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      if (tanggalLahir.isAfter(DateTime.now())) {
                        return;
                      }

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PengisianDataDiri4(
                            nama: widget.nama,
                            tinggi: widget.tinggi,
                            berat: widget.berat,
                            gender: widget.gender,
                            tanggalLahir: tanggalLahir,
                          ),
                        ),
                      );
                    },
                    child: Text(
                      'Lanjut',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: hijau,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
