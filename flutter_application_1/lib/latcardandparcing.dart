import 'package:flutter/material.dart';

void main() {
  runApp(const latcarddanparcing());
}

class latcarddanparcing extends StatelessWidget {
  const latcarddanparcing({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Belajar Card dan Parcing',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.yellow[200],
        appBar: AppBar(
          title: Center(
            child: Text(
              'Belajar Card dan Parcing',
              style: TextStyle(color: Colors.white),
            ),
          ),
          backgroundColor: Colors.red[700],
          leading: Icon(Icons.home, size: 40, color: Colors.white),
          actions: [
            Icon(Icons.search, size: 40, color: Colors.white),
            SizedBox(width: 10),
          ],
        ),
        body: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Column(
                  children: [
                    Icon(Icons.home, size: 50, color: Colors.black),
                    Text('Home', style: TextStyle(fontSize: 20)),
                  ],
                ),
              ),
              kartu(teks: 'Favorit', ikon: Icons.favorite, warna: Colors.pink),
              kartu(teks: 'Account', ikon: Icons.account_circle, warna: Colors.blue  ),
            ],
          ),
        ),
      ),
    );
  }
}

class kartu extends StatelessWidget {
  final String teks;
  final IconData ikon;
  final Color warna;
  const kartu({super.key, required this.teks, required this.ikon, required this.warna});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Card(
        child: Column(
          children: [
            Icon(ikon, size: 50, color: warna,),
            Text('$teks', style: TextStyle(fontSize: 20)), 
          ],
        ),
      ),
    );
  }
}
