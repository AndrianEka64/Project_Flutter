import 'package:flutter/material.dart';

class HalRadio extends StatelessWidget {
  const HalRadio({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Column(
          children: [
            Text('RADIO'),
            Icon(Icons.radio, size: 200,)
          ],
        ),
      ),
    );
  }
}