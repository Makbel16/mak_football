import 'package:flutter/material.dart';

class ClubScreen extends StatelessWidget {
  const ClubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Clubs & Achievements')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: ListTile(
              title: Text('Current Stage: Street Football'),
              subtitle: Text('Career ladder: Local Club → Division 2 → Division 1 → Elite Club'),
            ),
          ),
          Card(
            child: ListTile(
              title: Text('Achievements'),
              subtitle: Text('First Goal, 10 Goals, League Champion, Golden Boot (Phase 3).'),
            ),
          ),
        ],
      ),
    );
  }
}
