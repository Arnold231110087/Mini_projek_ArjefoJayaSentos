import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/mahasiswa.dart';

class DbHelper {
  static const String _dbName = 'mahasiswa.db';
  static const int _dbVersion = 1;
  static const String tableName = 'mahasiswa';

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initializeDB();
    return _database!;
  }

  Future<Database> initializeDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    return openDatabase(
      path,
      version: _dbVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $tableName (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nim TEXT NOT NULL,
            nama TEXT NOT NULL,
            kelas TEXT NOT NULL,
            jurusan TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<int> insertMahasiswa(Mahasiswa mhs) async {
    final db = await database;
    return await db.insert(tableName, mhs.toMap());
  }

  Future<List<Mahasiswa>> getAllMahasiswa() async {
    final db = await database;
    final result = await db.query(tableName, orderBy: 'id DESC');
    return result.map((e) => Mahasiswa.fromMap(e)).toList();
  }

  Future<int> updateMahasiswa(Mahasiswa mhs) async {
    final db = await database;
    return await db.update(
      tableName,
      mhs.toMap(),
      where: 'id = ?',
      whereArgs: [mhs.id],
    );
  }

  Future<int> deleteMahasiswa(int id) async {
    final db = await database;
    return await db.delete(tableName, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> resetDatabase() async {
    final db = await database;
    await db.delete(tableName);
  }

  Future<void> closeDB() async {
    final db = _database;
    if (db != null && db.isOpen) {
      await db.close();
      _database = null;
    }
  }
}
