import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  static const String DB_NAME = 'notes.db';
  static const String TABLE = 'notes';

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  static Future<Database> initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, DB_NAME);
    return openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute('''
          CREATE TABLE $TABLE (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            content TEXT,
            color TEXT,
            date TEXT
          )
        ''');
      },
    );
  }
  static Future<int> insert(Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert(TABLE, data);
  }
  static Future<List<Map<String, dynamic>>> getNotes() async {
    final db = await database;
    return await db.query(TABLE, orderBy: "date DESC");
  }
  static Future<int> delete(int id) async {
    final db = await database;
    return await db.delete(TABLE, where: 'id = ?', whereArgs: [id]);
  }
  static Future<int> update(Map<String, dynamic> data, int id) async {
    final db = await database;
    return await db.update(TABLE, data, where: 'id = ?', whereArgs: [id]);
  }
  static Future<List<Map<String, dynamic>>> searchNotes(String keyword) async {
    final db = await database;
    return await db.query(
      TABLE,
      where: 'title LIKE ? OR content LIKE ?',
      whereArgs: ['%$keyword%', '%$keyword%'],
    );
  }
}
