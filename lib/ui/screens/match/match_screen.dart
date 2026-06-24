import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mak_football/core/di/providers.dart';
import 'package:mak_football/game/street_match_game.dart';

class MatchScreen extends ConsumerStatefulWidget {
  const MatchScreen({super.key});

  @override
  ConsumerState<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends ConsumerState<MatchScreen> {
  late final StreetMatchGame _game;

  @override
  void initState() {
    super.initState();
    _game = StreetMatchGame(
      onGoal: () async {
        await ref.read(playerControllerProvider.notifier).addMatchRewards(
              xp: 35,
              money: 40,
              fans: 10,
            );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('GOAL! +35 XP, +\$40, +10 Fans')),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Play Match')),
      body: Stack(
        children: [
          GameWidget(game: _game),
          SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: ValueListenableBuilder<Duration>(
                valueListenable: _game.matchTimer,
                builder: (_, duration, child) {
                  final m = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
                  final s = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
                  return Card(
                    color: Colors.black.withValues(alpha: 0.45),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      child: Text(
                        '${_game.playerGoals} - ${_game.aiGoals}   $m:$s',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 20, bottom: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _ActionButton(
                    label: 'SHOOT',
                    color: Colors.redAccent,
                    onTap: () => _game.triggerAction(MatchAction.shoot),
                  ),
                  _ActionButton(
                    label: 'PASS',
                    color: Colors.blueAccent,
                    onTap: () => _game.triggerAction(MatchAction.pass),
                  ),
                  _ActionButton(
                    label: 'SKILL',
                    color: Colors.orange,
                    onTap: () => _game.triggerAction(MatchAction.skill),
                  ),
                  GestureDetector(
                    onTapDown: (_) => _game.setSprint(true),
                    onTapUp: (_) => _game.setSprint(false),
                    onTapCancel: () => _game.setSprint(false),
                    child: const _ActionButton(
                      label: 'SPRINT',
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.color,
    this.onTap,
  });

  final String label;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          minimumSize: const Size(110, 46),
        ),
        child: Text(label),
      ),
    );
  }
}
