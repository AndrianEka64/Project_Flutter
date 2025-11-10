import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Penyewaan Kendaraan Bali',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: const HalPenyewaan(),
    );
  }
}

class HalPenyewaan extends StatelessWidget {
  const HalPenyewaan({super.key});
  
  get KendaraanList => null;

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    final List<Map<String, String>> PenyewaanList = [
      {"nama": "Honda Vario", "gambar": "assets/image/Vario.jpg"},
      {"nama": "Honda Scoopy", "gambar": "assets/image/scoopy.jpg"},
      {"nama": "Nmax", "gambar": "assets/image/nmax.jpg"},
      {"nama": "Avanza", "gambar": "assets/image/avanza.jpg"},
      {"nama": "Alhard", "gambar": "assets/image/alphard.jpg"},
      {"nama": "Ertiga", "gambar": "assets/image/ertiga.jpg"},
      {"nama": "Innova", "gambar": "assets/image/Innova.jpg"},
      {"nama": "Xpander", "gambar": "assets/image/xpander.jpg"},
      {"nama": "Hiece", "gambar": "assets/image/hiece.jpg"},
      {"nama": "Elf", "gambar": "assets/image/elf.jpg"},
      
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Jenis Kendaraan"),
      ),
      body: ListView.builder(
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