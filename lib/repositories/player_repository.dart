import 'package:mak_football/core/database/app_database.dart';
import 'package:mak_football/models/player_profile.dart';

class PlayerRepository {
  PlayerRepository(this._database);

  final AppDatabase _database;

  Future<PlayerProfile> loadPlayer() async {
    final db = await _database.database;
    final rows = await db.query('player_profile', limit: 1);
    if (rows.isEmpty) {
      final rookie = PlayerProfile.streetRookie();
      await db.insert('player_profile', rookie.toMap());
      return rookie;
    }
    return PlayerProfile.fromMap(rows.first);
  }

  Future<void> savePlayer(PlayerProfile profile) async {
    final db = await _database.database;
    final rows = await db.query('player_profile', columns: ['id'], limit: 1);
    if (rows.isEmpty) {
      await db.insert('player_profile', profile.toMap());
      return;
    }
    final id = rows.first['id'] as int;
    await db.update(
      'player_profile',
      profile.toMap(),
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
