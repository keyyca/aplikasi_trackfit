
import 'package:flutter/material.dart';
import 'pengisian_data_diri_3.dart';

class PengisianDataDiri2 extends StatefulWidget {
  final String nama;
  final double tinggi;
  final double berat;

  const PengisianDataDiri2({
    super.key,
    required this.nama,
    required this.tinggi,
    required this.berat,
  });

  @override
  State<PengisianDataDiri2> createState() =>
      _PengisianDataDiri2State();
}

class _PengisianDataDiri2State
    extends State<PengisianDataDiri2> {
  String? genderDipilih;

  final Color hijau = const Color(0xFF55BFAF);
  final Color hijauMuda = const Color(0xFFB8E8DF);

  Widget pilihanGender(String gender, IconData ikon) {
    final bool terpilih = genderDipilih == gender;

    return GestureDetector(
      onTap: () {
        setState(() {
          genderDipilih = gender;
        });
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 25),
        decoration: BoxDecoration(
          color: terpilih
              ? const Color(0xFFEAF8F4)
              : const Color(0xFFF7F8FA),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: terpilih
                ? hijau
                : const Color(0xFFE5E8EC),
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            Icon(
              ikon,
              size: 55,
              color: terpilih ? hijau : const Color(0xFF9299A3),
            ),
            const SizedBox(height: 10),
            Text(
              gender,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: terpilih
                    ? hijau
                    : const Color(0xFF263238),
              ),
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

              const Text(
                'Apa jenis kelaminmu?',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF18212B),
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                'Informasi ini membantu kami memberikan\n'
                'rekomendasi yang sesuai untukmu.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10,
                  color: Color(0xFF9299A3),
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 30),

              pilihanGender('Laki-laki', Icons.male),

              const SizedBox(height: 15),

              pilihanGender('Perempuan', Icons.female),

              const Spacer(),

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
                      if (genderDipilih == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Silakan pilih jenis kelamin terlebih dahulu.',
                            ),
                          ),
                        );
                        return;
                      }

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PengisianDataDiri3(
                            nama: widget.nama,
                            tinggi: widget.tinggi,
                            berat: widget.berat,
                            gender: genderDipilih!,
                          ),
                        ),
                      );
                    },
                    child: Text(
                      'Next',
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

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
