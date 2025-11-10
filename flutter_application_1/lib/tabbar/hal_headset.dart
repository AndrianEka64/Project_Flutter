import 'package:flutter/material.dart';

class HalHeadset extends StatelessWidget {
  const HalHeadset({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Column(
          children: [
            Text('HEADSET'),
            Icon(Icons.headset, size: 200,)
          ],
        ),
      ),
    );
  }
}