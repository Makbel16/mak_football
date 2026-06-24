import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mak_football/core/constants/app_constants.dart';
import 'package:mak_football/core/database/app_database.dart';
import 'package:mak_football/models/player_profile.dart';
import 'package:mak_football/repositories/player_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) => AppDatabase.instance);

final playerRepositoryProvider = Provider<PlayerRepository>(
  (ref) => PlayerRepository(ref.watch(appDatabaseProvider)),
);

class PlayerController extends AutoDisposeAsyncNotifier<PlayerProfile> {
  @override
  Future<PlayerProfile> build() async {
    return ref.read(playerRepositoryProvider).loadPlayer();
  }

  Future<void> addMatchRewards({
    required int xp,
    required int money,
    required int fans,
  }) async {
    final current = state.valueOrNull;
    if (current == null) return;
    var next = current.copyWith(
      xp: current.xp + xp,
      money: current.money + money,
      fans: current.fans + fans,
      fame: current.fame + (fans ~/ 2),
    );

    while (next.xp >= _xpForLevel(next.level) && next.level < AppConstants.maxLevel) {
      next = next.copyWith(
        xp: next.xp - _xpForLevel(next.level),
        level: next.level + 1,
      );
    }

    state = AsyncData(next);
    await ref.read(playerRepositoryProvider).savePlayer(next);
  }

  int _xpForLevel(int level) => AppConstants.baseXpPerLevel + (level * 20);
}

final playerControllerProvider =
    AsyncNotifierProvider.autoDispose<PlayerController, PlayerProfile>(
  PlayerController.new,
);
