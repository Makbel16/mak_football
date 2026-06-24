import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();
  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final basePath = await getDatabasesPath();
    final dbPath = p.join(basePath, 'football_street_legend.db');
    _db = await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE player_profile(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            nationality TEXT NOT NULL,
            age INTEGER NOT NULL,
            position TEXT NOT NULL,
            level INTEGER NOT NULL,
            xp INTEGER NOT NULL,
            money INTEGER NOT NULL,
            fame INTEGER NOT NULL,
            fans INTEGER NOT NULL,
            pace INTEGER NOT NULL,
            shooting INTEGER NOT NULL,
            passing INTEGER NOT NULL,
            dribbling INTEGER NOT NULL,
            defending INTEGER NOT NULL,
            physical INTEGER NOT NULL,
            stamina INTEGER NOT NULL,
            vision INTEGER NOT NULL,
            freeKicks INTEGER NOT NULL,
            potential INTEGER NOT NULL
          );
        ''');
      },
    );
    return _db!;
  }
}
