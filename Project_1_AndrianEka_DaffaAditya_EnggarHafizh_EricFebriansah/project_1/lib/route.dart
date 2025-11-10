import 'package:flutter/material.dart';
import 'package:project_1/beranda.dart';

void main(){
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    routes: {
      '/beranda':(contex)=>Beranda(),
    },
    initialRoute: '/beranda',
  ));
}