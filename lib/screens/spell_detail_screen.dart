import 'package:flutter/material.dart';

class SpellDetailScreen extends StatelessWidget {
  final String spellId;

  const SpellDetailScreen({super.key, required this.spellId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Spell Details'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: Text(
          'Spell Detail Screen - Coming Soon!\nID: $spellId',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
