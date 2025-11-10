import 'package:flutter/material.dart';
import 'package:flutter_application_1/page/halaman1.dart';
void main(){
  runApp(LatNavigasi1());
}
class LatNavigasi1 extends StatelessWidget {
  const LatNavigasi1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:'latihan navigasi 1',
      home:Halaman1(),
    );
  }
}