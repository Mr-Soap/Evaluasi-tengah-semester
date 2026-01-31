import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/daily_finance.dart';

class DbHelper {
  static final DbHelper instance = DbHelper._init();
  static Database? _database;
  DbHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('finance.db');
    return _database!;

  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE finance (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT,
        day TEXT,
        saldoAwal INTEGER,
        pemasukan INTEGER,
        kebutuhan INTEGER,
        jajan INTEGER,
        darurat INTEGER,
        saldoAkhir INTEGER
      )
    ''');
  }

  Future<int> delete(int id) async {
    final db = await database;
    return await db.delete('finance', where: 'id = ?', whereArgs: [id]);
  }

  Future<DailyFinance> insert(DailyFinance item) async {
    final db = await database;
    int id = await db.insert('finance', item.toMap());
    return item.copyWith(id: id);
  }

  Future<List<DailyFinance>> fetchAll() async {
    final db = await instance.database;
    final result = await db.query('finance', orderBy: 'date DESC');
    return result.map((row) {
      return DailyFinance(
        id: row['id'] as int,
        date: DateTime.parse(row['date'] as String),
        day: row['day'] as String,
        saldoAwal: row['saldoAwal'] as int,
        pemasukan: row['pemasukan'] as int,
        kebutuhan: row['kebutuhan'] as int,
        jajan: row['jajan'] as int,
        darurat: row['darurat'] as int,
        saldoAkhir: row['saldoAkhir'] as int,
      );
    }).toList();
  }

  Future<DailyFinance?> getLastRecord() async {
    final db = await database;
    final result = await db.query(
      'finance',
      orderBy: 'id DESC',
      limit: 1,
    );
    if (result.isNotEmpty) {
      return DailyFinance.fromMap(result.first);
    }
    return null;
  }

  Future<int> getSaldoSaatIni() async {
     final records = await DbHelper.instance.fetchAll(); // semua catatan
     int saldo = 0;
     if (records.isNotEmpty) {
      saldo = records.first.saldoAwal; // saldo awal hari pertama
      for (var record in records) {
        saldo += record.pemasukan - record.totalPengeluaran;
      }
    }
    return saldo;
  }
}