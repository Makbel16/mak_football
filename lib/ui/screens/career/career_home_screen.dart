import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mak_football/core/di/providers.dart';
import 'package:mak_football/ui/screens/club/club_screen.dart';
import 'package:mak_football/ui/screens/match/match_screen.dart';
import 'package:mak_football/ui/screens/settings/settings_screen.dart';
import 'package:mak_football/ui/screens/store/store_screen.dart';
import 'package:mak_football/ui/screens/training/training_screen.dart';
import 'package:mak_football/ui/widgets/menu_button.dart';
import 'package:mak_football/ui/widgets/player_dashboard_card.dart';

class CareerHomeScreen extends ConsumerWidget {
  const CareerHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerAsync = ref.watch(playerControllerProvider);
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF06121E), Color(0xFF0F2A1C), Color(0xFF06121E)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Football Street Legend',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    'From the Streets to World Football Glory.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 14),
                  playerAsync.when(
                    data: (p) => PlayerDashboardCard(profile: p),
                    loading: () => const Card(child: Padding(
                      padding: EdgeInsets.all(16),
                      child: LinearProgressIndicator(),
                    )),
                    error: (e, _) => Card(child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text('Failed to load profile: $e'),
                    )),
                  ),
                  const SizedBox(height: 12),
                  MenuButton(
                    label: '▶ Play Career',
                    icon: Icons.sports_soccer,
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MatchScreen()),
                    ),
                  ),
                  MenuButton(
                    label: '⚽ Quick Match',
                    icon: Icons.flash_on_rounded,
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MatchScreen()),
                    ),
                  ),
                  MenuButton(
                    label: '🏋 Training',
                    icon: Icons.fitness_center,
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const TrainingScreen()),
                    ),
                  ),
                  MenuButton(
                    label: '👤 My Player',
                    icon: Icons.person,
                    onPressed: () {},
                  ),
                  MenuButton(
                    label: '🏆 Achievements',
                    icon: Icons.emoji_events,
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ClubScreen()),
                    ),
                  ),
                  MenuButton(
                    label: '🛒 Store',
                    icon: Icons.store,
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const StoreScreen()),
                    ),
                  ),
                  MenuButton(
                    label: '⚙ Settings',
                    icon: Icons.settings,
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SettingsScreen()),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
