import 'package:flutter/material.dart';

void main(){
  runApp(LatImage());
}

class LatImage extends StatelessWidget {
  const LatImage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Latihan Gambar',
      home: Scaffold( 
        appBar: AppBar(),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQJXgF6_LVdCnO7TL4h7lzTTvJnjfU50W4ydw&s', scale: 1,),
              Image.asset('asset/image/bil.jpeg'),
              Image.asset('asset/image/mobil.jpeg'),
            ],
          ),
        ), 
      ),
    );
  }
}