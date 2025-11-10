import 'package:flutter/material.dart';

class ShopNav2 extends StatefulWidget {
  const ShopNav2({super.key});

  @override
  State<ShopNav2> createState() => _ShopNav2State();
}

class _ShopNav2State extends State<ShopNav2> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 250,
        height: 250,
        color: const Color.fromARGB(255, 255, 0, 0),
        child: Text('SHOP'),
      ),
    );
  }
}