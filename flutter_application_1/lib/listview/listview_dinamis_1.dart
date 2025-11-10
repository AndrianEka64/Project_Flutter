import 'package:flutter/material.dart';
void main(){
  runApp(ListviewDinamis1());
}

class ListviewDinamis1 extends StatelessWidget {
  const ListviewDinamis1({super.key});

  final List<String> elektronik=const[
    'Radio',
    'Televisi',
    'Monitor',
    'Smartphone',
    'Remote',
    'Laptop',
    'Headset',
    'Mouse',
    'keyboard',
    'Speaker',
    'Microphone',
    'Remixer',
    'Taso'
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('ListView Dinamis 1 Wooo'),),
        body: ListView.builder(
          itemCount: elektronik.length,
          itemBuilder: (context, index) {
           return ListTile(
              leading: Icon(Icons.electric_meter),
              title: Text(elektronik[index]),
              subtitle: Text('ini adalah ${elektronik[index]}'),
            );
          },
        ),
      ),
    );
  }
}