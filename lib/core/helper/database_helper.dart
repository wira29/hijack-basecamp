import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static const String _databaseName = 'hijack.db';
  static const int _databaseVersion = 1;
  static Database? _database;

  DatabaseHelper._();

  static DatabaseHelper get instance => DatabaseHelper._();

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = '$dbPath/$_databaseName';

    final database = await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
    return database;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE maps (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        location TEXT,
        file TEXT
      )
    ''');
  }
}
