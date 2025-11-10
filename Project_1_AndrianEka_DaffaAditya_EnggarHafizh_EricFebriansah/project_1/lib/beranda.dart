import 'package:flutter/material.dart';
import 'package:project_1/wisata/makanan.dart';
import 'package:project_1/wisata/penginapan.dart';
import 'package:project_1/wisata/persewaan.dart';
import 'package:project_1/wisata/wisata1.dart';


class Beranda extends StatefulWidget {
  const Beranda({super.key});

  @override
  State<Beranda> createState() => _BerandaState();
}

class _BerandaState extends State<Beranda> {
  int _index = 0;
  final tampilan = [Wisata(),Penginapan(),Makanan(),Persewaan()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Aplikasi Wisata Bali'),
        backgroundColor: Colors.blue[300],
      ),
      body: tampilan[_index],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.beach_access),
            label: 'Wisata',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.holiday_village),
            label: 'Penginapan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: 'Makanan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.car_rental_outlined),
            label: 'Persewaan',
          ),
        ],
        currentIndex: _index,
        backgroundColor: Colors.blue[300],
        selectedItemColor: const Color.fromARGB(255, 0, 0, 0),
        unselectedItemColor: Colors.grey,
        onTap: (value) {
          setState(() {
            _index = value;
          });
        },
      ),
    );
  }
}
