import 'package:flutter/material.dart';
import 'package:mak_football/models/player_profile.dart';

class PlayerDashboardCard extends StatelessWidget {
  const PlayerDashboardCard({super.key, required this.profile});

  final PlayerProfile profile;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${profile.name}  |  OVR ${profile.overall}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text('Level ${profile.level}  •  XP ${profile.xp}  •  \$${profile.money}'),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: (profile.xp % 140) / 140),
            const SizedBox(height: 8),
            Text('Fame ${profile.fame}  •  Fans ${profile.fans}'),
          ],
        ),
      ),
    );
  }
}
