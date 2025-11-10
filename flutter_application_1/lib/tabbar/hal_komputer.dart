import 'package:flutter/material.dart';

class HalKomputer extends StatelessWidget {
  const HalKomputer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Column(
          children: [
            Text('KOMPUTER'),
            Icon(Icons.computer, size: 200,)
          ],
        ),
      ),
    );
  }
}