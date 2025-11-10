import 'package:flutter/material.dart';
import 'package:flutter_application_1/page/halaman2.dart';

class Halaman1 extends StatelessWidget {
  const Halaman1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('halmaan 1'),),
      body: Center(
        child: ElevatedButton(
          onPressed: (){
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Halaman2(),)
             );
          }, 
          child: Text('kehalaman 2')
        ),
      ),
    );
  }
}