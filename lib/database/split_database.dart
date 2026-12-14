import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/split_record.dart';

class SplitDatabase {
  SplitDatabase._();
  static final SplitDatabase instance = SplitDatabase._();

  static const _dbName = 'bill_split.db';
  static const _table = 'splits';
  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final path = join(await getDatabasesPath(), _dbName);
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_table (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            bill_amount REAL NOT NULL,
            people INTEGER NOT NULL,
            tip_percent REAL NOT NULL,
            tax_percent REAL NOT NULL,
            tip_amount REAL NOT NULL,
            tax_amount REAL NOT NULL,
            grand_total REAL NOT NULL,
            per_person REAL NOT NULL,
            created_at TEXT NOT NULL,
            note TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<SplitRecord> insert(SplitRecord record) async {
    final db = await database;
    final id = await db.insert(_table, record.toMap()..remove('id'));
    return SplitRecord(
      id: id,
      billAmount: record.billAmount,
      people: record.people,
      tipPercent: record.tipPercent,
      taxPercent: record.taxPercent,
      tipAmount: record.tipAmount,
      taxAmount: record.taxAmount,
      grandTotal: record.grandTotal,
      perPerson: record.perPerson,
      createdAt: record.createdAt,
      note: record.note,
    );
  }

  Future<List<SplitRecord>> getAll() async {
    final db = await database;
    final rows = await db.query(_table, orderBy: 'created_at DESC');
    return rows.map(SplitRecord.fromMap).toList();
  }

  Future<void> delete(int id) async {
    final db = await database;
    await db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clear() async {
    final db = await database;
    await db.delete(_table);
  }
}

