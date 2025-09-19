import 'package:flutter/material.dart';

class PotionDetailScreen extends StatelessWidget {
  final String potionId;

  const PotionDetailScreen({super.key, required this.potionId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Potion Details'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: Text(
          'Potion Detail Screen - Coming Soon!\nID: $potionId',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
