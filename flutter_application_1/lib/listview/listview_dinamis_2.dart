import 'package:flutter/material.dart';

void main(){
  runApp(ListviewDinamis2());
}
class ListviewDinamis2 extends StatelessWidget {
  const ListviewDinamis2({super.key});

  final List<Map<String, dynamic>> kendaraan = const[
    {'nama': 'NMax','tahun': 2018},
    {'nama': 'Scoopy','tahun': 2019},
    {'nama': 'Vixion','tahun': 2017},
    {'nama': 'Fazzio','tahun': 2024},
    {'nama': 'YZR R1','tahun': 2023},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('ListView Dinamis 2 Wooo'),),
        body: ListView.builder(
          itemCount: kendaraan.length,
          itemBuilder: (context, index) {
            return ListTile(
              leading: Icon(Icons.directions_bike),
              title: Text(kendaraan[index]['nama']),
              subtitle: Text('Tahun - ${kendaraan[index]['tahun']}'),
            );
          },
        ),
      ),
    );
  } 
}