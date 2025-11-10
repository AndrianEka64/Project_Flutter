import 'package:flutter/material.dart';

class Persewaan extends StatelessWidget {
  const Persewaan({super.key});

  @override
  Widget build(BuildContext context) {
     final List<Map<String, String>> KendaraanList= [
      {"nama": "Honda Vario", "gambar": "assets/images/kendaraan/Vario.jpg"},
      {"nama": "Honda Scoopy", "gambar": "assets/images/kendaraan/scoopy.jpg"},
      {"nama": "Nmax", "gambar": "assets/images/kendaraan/nmax.jpg"},
      {"nama": "Avanza", "gambar": "assets/images/kendaraan/avanza.jpg"},
      {"nama": "Alphard", "gambar": "assets/images/kendaraan/alphard.jpg"},
      {"nama": "Ertiga", "gambar": "assets/images/kendaraan/ertiga.jpg"},
      {"nama": "Innova", "gambar": "assets/images/kendaraan/Innova.jpg"},
      {"nama": "Xpander", "gambar": "assets/images/kendaraan/xpander.jpg"},
      {"nama": "Hiece", "gambar": "assets/images/kendaraan/hiece.jpg"},
      {"nama": "Elf", "gambar": "assets/images/kendaraan/elf.jpg"},
    ];
    return Container(
      child: ListView.builder(
        itemCount: KendaraanList.length,
        itemBuilder: (context, index) {
          final kendaraan = KendaraanList[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Image.asset(
                kendaraan["gambar"]!,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
              title: Text(kendaraan["nama"]!),
              subtitle: const Text("Penyewaan Kendaraan"),
            ),
          );
        },
      ),
    );
  }
}