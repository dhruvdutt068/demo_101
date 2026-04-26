import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/skin_log_model.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  static Database? _database;

  factory DatabaseService() => _instance;
  DatabaseService._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = join(await getDatabasesPath(), 'skincare.db');
    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE skin_logs (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            date TEXT NOT NULL,
            hydrationLevel INTEGER NOT NULL,
            acneLevel INTEGER NOT NULL,
            overallRating INTEGER NOT NULL,
            notes TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<int> insertLog(SkinLog log) async {
    final db = await database;
    return await db.insert('skin_logs', log.toMap());
  }

  Future<List<SkinLog>> getAllLogs() async {
    final db = await database;
    final maps = await db.query('skin_logs', orderBy: 'id DESC');
    return maps.map((m) => SkinLog.fromMap(m)).toList();
  }

  Future<int> updateLog(SkinLog log) async {
    final db = await database;
    return await db.update(
      'skin_logs',
      log.toMap(),
      where: 'id = ?',
      whereArgs: [log.id],
    );
  }

  Future<int> deleteLog(int id) async {
    final db = await database;
    return await db.delete('skin_logs', where: 'id = ?', whereArgs: [id]);
  }
}
