import 'package:flutter/material.dart';

class HalSmartphone extends StatelessWidget {
  const HalSmartphone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Column(
          children: [
            Text('SMARTPHONE'),
            Icon(Icons.smartphone, size: 200,)
          ],
        ),
      ),
    );
  }
}