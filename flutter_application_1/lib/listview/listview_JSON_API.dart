import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main(){
  runApp(ListviewJsonApi());
}
class ListviewJsonApi extends StatefulWidget {
  const ListviewJsonApi({super.key});

  @override
  State<ListviewJsonApi> createState() => _ListviewJsonApiState();
}

class _ListviewJsonApiState extends State<ListviewJsonApi> {
  List<dynamic> pengguna = [];
  //fungsi mengambil data dari JSON / API
  Future<void> ambilData() async{
    final respon = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));
    if (respon.statusCode == 200) {
      setState(() {
        pengguna = jsonDecode(respon.body);
      });
    } else {
      throw Exception('Gagal Mengambil Data');
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    ambilData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('ListView Json Api Woo'),),
        body: pengguna.isEmpty
        ? Center(child: CircularProgressIndicator(),)
        : ListView.builder(
          itemCount: pengguna.length,
          itemBuilder: 
          (context, index) {
          return ListTile(
            leading: Icon(Icons.person),
            title: Text(pengguna[index]['name']),
            subtitle: Text('Email : ${pengguna[index]['email']}'),
          );
        },),
      ),
    );
  }
}