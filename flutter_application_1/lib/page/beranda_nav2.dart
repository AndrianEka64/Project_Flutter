import 'package:flutter/material.dart';
import 'package:flutter_application_1/page/home_nav2.dart';
import 'package:flutter_application_1/page/inbox_nav2.dart';
import 'package:flutter_application_1/page/shop_nav2.dart';

class BerandaNav2 extends StatefulWidget {
  const BerandaNav2({super.key});

  @override
  State<BerandaNav2> createState() => _BerandaNav2State();
}

class _BerandaNav2State extends State<BerandaNav2> {
  int _index = 0;
  final tampilan= [
    HomeNav2(),
    ShopNav2(),
    InboxNav2()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      backgroundColor: Colors.amber,
        title: Center(
          child: Text(
            'Beranda Navigasi Ian',
            style: TextStyle(color: Colors.black),
          ),
        ),
      ),
      body: tampilan[_index],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Shop'),
          BottomNavigationBarItem(icon: Icon(Icons.chat ), label: 'Inbox'),
        ],
        currentIndex: _index,
        backgroundColor: Colors.lightBlue,
        selectedItemColor: Colors.greenAccent,
        unselectedItemColor: Colors.grey,
        onTap: (value) {
          setState(() {
            _index = value;
          });
        },
      ),
    );
  }
}