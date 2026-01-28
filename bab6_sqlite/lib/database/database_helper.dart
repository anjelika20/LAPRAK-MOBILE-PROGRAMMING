import 'dart:io';

import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('mahasiswa.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    // INIT SQLITE FOR DESKTOP (WINDOWS)
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    final dbPath = await databaseFactory.getDatabasesPath();
    final path = join(dbPath, fileName);

    return await databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: _createDB,
      ),
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE mahasiswa (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        nim TEXT NOT NULL
      )
    ''');
  }

  // CREATE
  Future<int> insertMahasiswa(String nama, String nim) async {
    final db = await instance.database;
    return await db.insert('mahasiswa', {
      'nama': nama,
      'nim': nim,
    });
  }

  // READ
  Future<List<Map<String, dynamic>>> getMahasiswa() async {
    final db = await instance.database;
    return await db.query('mahasiswa');
  }

  // UPDATE
  Future<int> updateMahasiswa(int id, String nama, String nim) async {
    final db = await instance.database;
    return await db.update(
      'mahasiswa',
      {'nama': nama, 'nim': nim},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // DELETE
  Future<int> deleteMahasiswa(int id) async {
    final db = await instance.database;
    return await db.delete(
      'mahasiswa',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
