import 'package:flutter/material.dart';

class TrainingScreen extends StatelessWidget {
  const TrainingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const drills = [
      'Sprint Training',
      'Dribbling Training',
      'Passing Training',
      'Shooting Training',
      'Free Kick Training',
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Training')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: drills.length,
        itemBuilder: (_, index) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.sports_score),
              title: Text(drills[index]),
              subtitle: const Text('Mini-game module placeholder (Phase 2).'),
              trailing: const Icon(Icons.play_arrow),
            ),
          );
        },
      ),
    );
  }
}
