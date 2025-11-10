import 'package:flutter/material.dart';

class Penginapan extends StatelessWidget {
  const Penginapan({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> penginapan = [
      {
        'img': 'assets/images/hotel/COMOUmaCanggu.jpg',
        'nama': 'COMO Uma Canggu Bali',
      },
      {'img': 'assets/images/hotel/hanging.jpg', 'nama': 'hanging Bali'},
      {'img': 'assets/images/hotel/hardrock.jpg', 'nama': 'hard rock'},
      {
        'img': 'assets/images/hotel/HyattRegencyBali.jpg',
        'nama': 'Hyatt Regency Bali',
      },
      {'img': 'assets/images/hotel/themulia.jpg', 'nama': 'the mulia'},
      {'img': 'assets/images/hotel/thelegian.jpg', 'nama': 'the legian'},
      {'img': 'assets/images/hotel/ViceroyBali.jpg', 'nama': 'Viceroy Bali'},
      {'img': 'assets/images/hotel/wbali.jpg', 'nama': 'hotel w bali'},
      {
        'img': 'assets/images/hotel/PadmaResortUbud.jpg',
        'nama': 'Padma Resort Ubud',
      },
      {'img': 'assets/images/hotel/maya.jpg', 'nama': 'Hotel maya Bali'},
    ];
    return Container(
      child: SafeArea(
        child: Column(
          children: [
            // Judul & Deskripsi
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Rekomendasi Penginapan di Bali',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Temukan penginapan nyaman, harga bersahabat, '
                    'dan fasilitas lengkap untuk liburan Anda di Bali.',
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),

            // GridView 2 kolom
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  children: List.generate(penginapan.length, (index) {
                    return Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // gambar lebih besar
                          Image.asset(
                            penginapan[index]['img']!,
                            height: 220, // <- ukuran lebih besar
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              penginapan[index]['nama']!,
                              style: TextStyle(fontSize: 15),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
