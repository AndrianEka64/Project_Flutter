import 'package:flutter/material.dart';

class Wisata extends StatelessWidget {
  const Wisata({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 10),
            kartu(
              teks: 'Tanah Lot',
              gambar: Image.asset('assets/images/tanahlot.jpg'),
              alamat: 'Beraban, Kec. Kediri, Kabupaten Tabanan, Bali',
            ),
            SizedBox(height: 10),
            kartu(
              teks: 'Bali Safari',
              gambar: Image.asset('assets/images/bali_safari.jpg'),
              alamat: 'Jalan Prof. Dr. Ida Bagus Mantra, Gianyar, Bali',
            ),
            SizedBox(height: 10),
            kartu(
              teks: 'Danau batur',
              gambar: Image.asset('assets/images/danau_batur.jpg'),
              alamat: 'Kecamatan Kintamani, Kabupaten Bangli, Bali',
            ),
            SizedBox(height: 10),
            kartu(
              teks: 'Patung GWK',
              gambar: Image.asset('assets/images/bali_safari.jpg'),
              alamat:
                  'Jl. Raya Uluwatu, Ungasan, Kuta Selatan, Kabupaten Badung, Bali',
            ),
            SizedBox(height: 10),
            kartu(
              teks: 'Pantai Pandawa',
              gambar: Image.asset('assets/images/pandawa.jpg'),
              alamat:
                  'Desa Kutuh, Kecamatan Kuta Selatan, Kabupaten Badung, Bali',
            ),
            SizedBox(height: 10),
            kartu(
              teks: 'Pantai Kute',
              gambar: Image.asset('assets/images/kute.jpg'),
              alamat:
                  'Desa Kuta, Kecamatan Kuta, Kabupaten Badung, Provinsi Bali',
            ),
            SizedBox(height: 10),
            kartu(
              teks: 'Pantai Seminyak',
              gambar: Image.asset('assets/images/pantai_seminyak.jpg'),
              alamat: 'Desa Seminyak, Kecamatan Kuta Utara, Kabupaten Badun',
            ),
            SizedBox(height: 10),
            kartu(
              teks: 'Pura Uluwatu',
              gambar: Image.asset('assets/images/pura_uluwatu.jpg'),
              alamat: 'Pecatu, Kec. Kuta Sel., Kabupaten Badung, Bali',
            ),
            SizedBox(height: 10),
            kartu(
              teks: 'Tegalalang Rice Terrace',
              gambar: Image.asset('assets/images/Tegalalang_Rice_Terrace.jpg'),
              alamat:
                  'Desa Tegalalang, Kecamatan Tegalalang, Kabupaten Gianyar, Bali',
            ),
          ],
        ),
      ),
    );
  }
}

class kartu extends StatelessWidget {
  final String teks;
  final Image gambar;
  final String alamat;
  const kartu({
    super.key,
    required this.teks,
    required this.gambar,
    required this.alamat,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      height: 80,
      child: Container(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                gambar,
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$teks', style: TextStyle(fontSize: 20)),
                    SizedBox(height: 5),
                    Text('$alamat', style: TextStyle(fontSize: 10)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}