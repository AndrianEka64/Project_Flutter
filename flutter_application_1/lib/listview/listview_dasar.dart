import 'package:flutter/material.dart';

void main(){
  runApp(ListviewDasar());
}
class ListviewDasar extends StatelessWidget {
  const ListviewDasar({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('ListView Dasar woo'),),
        body: ListView(
          children: [
            ListTile(
              leading: Icon(Icons.account_circle),
              title: Text('Person 1'),
              subtitle: Text('081234567890'),
              trailing: Icon(Icons.phone),
            ),
            ListTile(
              leading: Icon(Icons.account_circle),
              title: Text('Person 2'),
              subtitle: Text('081234567890'),
              trailing: Icon(Icons.phone),
            ),
            ListTile(
              leading: Icon(Icons.account_circle),
              title: Text('Person 3'),
              subtitle: Text('081234567890'),
              trailing: Icon(Icons.phone),
            ),
            ListTile(
              leading: Icon(Icons.account_circle),
              title: Text('Person 4'),
              subtitle: Text('081234567890'),
              trailing: Icon(Icons.phone),
            ),
          ],
        ),
      ),
    );
  }
}