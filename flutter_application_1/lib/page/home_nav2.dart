import 'package:flutter/material.dart';

class HomeNav2 extends StatefulWidget {
  const HomeNav2({super.key});

  @override
  State<HomeNav2> createState() => _HomeNav2State();
}

class _HomeNav2State extends State<HomeNav2> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 250,
        height: 250,
        color: Colors.amber,
        child: Text('HOME'),
      ),
    );
  }
}