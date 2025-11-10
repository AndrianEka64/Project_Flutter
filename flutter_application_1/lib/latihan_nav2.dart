import 'package:flutter/material.dart';
import 'package:flutter_application_1/page/beranda_nav2.dart';

void main(){
  runApp(
    MaterialApp(
      routes: {
        '/beranda': (context) => BerandaNav2(),
      },
      initialRoute: '/beranda',
    )
  );
}