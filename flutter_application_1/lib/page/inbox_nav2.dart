import 'package:flutter/material.dart';

class InboxNav2 extends StatefulWidget {
  const InboxNav2({super.key});

  @override
  State<InboxNav2> createState() => _InboxNav2State();
}

class _InboxNav2State extends State<InboxNav2> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 250,
        height: 250,
        color: const Color.fromARGB(255, 0, 255, 21),
        child: Text('INBOX'),
      ),
    );
  }
}