import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/kue.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('kueku_jambi.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE aneka_kue (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        jenis TEXT NOT NULL,
        harga INTEGER NOT NULL,
        stok INTEGER NOT NULL,
        deskripsi TEXT NOT NULL DEFAULT '',
        jumlah_pesan INTEGER NOT NULL DEFAULT 0
      )
    ''');
  }

  Future<List<Kue>> ambilSemuaKue() async {
    final db = await instance.database;
    final maps = await db.query('aneka_kue', orderBy: 'id DESC');
    return maps.map((map) => Kue.fromMap(map)).toList();
  }

  Future<int> tambahKue(Kue kue) async {
    final db = await instance.database;
    return db.insert('aneka_kue', kue.toMap());
  }

  Future<int> ubahKue(Kue kue) async {
    final db = await instance.database;
    return db.update(
      'aneka_kue',
      kue.toMap(),
      where: 'id = ?',
      whereArgs: [kue.id],
    );
  }

  Future<int> hapusKue(int id) async {
    final db = await instance.database;
    return db.delete(
      'aneka_kue',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}