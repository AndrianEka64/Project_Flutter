import 'package:flutter/material.dart';

class Halaman2 extends StatelessWidget {
  const Halaman2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Halaman 2'),
        automaticallyImplyLeading: false,
        ),
      body: Center(
          child: ElevatedButton(
          onPressed: (){
            Navigator.pop(context,);
          }, 
          child: Text('kehalaman 1')
        ),
      ),
    );
  }
}