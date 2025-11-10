import 'package:flutter/material.dart';

class Makanan extends StatelessWidget {
  const Makanan({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> makananList = [
      {"nama": "Sate Campur", "gambar": "assets/images/makanan/SateCampurBali.jpg"},
      {"nama": "Ayam Betutu", "gambar": "assets/images/makanan/ayambetutu2.jpg"},
      {"nama": "Sate Lilit", "gambar": "assets/images/makanan/satelilit.jpg"},
      {"nama": "Lawar", "gambar": "assets/images/makanan/lawar.jpg"},
      {"nama": "Babi Guling", "gambar": "assets/images/makanan/babiguling.jpg"},

      {"nama": "Sambal matah", "gambar": "assets/images/makanan/SambalMatah.jpg"},
      {"nama": "Tipat  Cantok", "gambar": "assets/images/makanan/TipatCantok.jpg"},
      {"nama": "Tum Ayam", "gambar": "assets/images/makanan/TumAyam.jpg"},
      {"nama": "Lak Lak", "gambar": "assets/images/makanan/Laklak.jpg"},
      {"nama": "Bebek Timbungan Bali", "gambar": "assets/images/makanan/BebekTimbunganBali.jpg"},
    ];
    return Container(
      child: ListView.builder(
        itemCount: makananList.length,
        itemBuilder: (context, index) {
          final makanan = makananList[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Image.asset(
                makanan["gambar"]!,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
              title: Text(makanan["nama"]!),
              subtitle: const Text("Kuliner khas Bali"),
            ),
          );
        },
      ),
    );
  }
}