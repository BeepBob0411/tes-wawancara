import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {

  static final DbHelper _instance = DbHelper._internal();
  factory DbHelper() => _instance;
  DbHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  // =========================
  // INIT DATABASE
  // =========================

  Future<Database> _initDB() async {

    String path = join(await getDatabasesPath(), 'akademik.db');

    return await openDatabase(
      path,
      version: 2,
      onCreate: _onCreate,
    );

  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE siswa(
        id_siswa INTEGER PRIMARY KEY AUTOINCREMENT,
        nis TEXT,
        nama_siswa TEXT,
        kelas TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE matpel(
        id_matpel INTEGER PRIMARY KEY AUTOINCREMENT,
        nama_matpel TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE ujian(
        id_ujian INTEGER PRIMARY KEY AUTOINCREMENT,
        nama_ujian TEXT,
        id_matpel INTEGER,
        tanggal TEXT,
        FOREIGN KEY (id_matpel) REFERENCES matpel (id_matpel)
      )
    ''');

    await db.execute('''
      CREATE TABLE nilai_ujian(
        id_nilai INTEGER PRIMARY KEY AUTOINCREMENT,
        id_siswa INTEGER,
        id_ujian INTEGER,
        nilai INTEGER,
        status TEXT,
        FOREIGN KEY (id_siswa) REFERENCES siswa (id_siswa),
        FOREIGN KEY (id_ujian) REFERENCES ujian (id_ujian)
      )
    ''');

  }
  // CRUD SISWA
  Future<List<Map<String,dynamic>>> getAllSiswa() async {
    final db = await database;
    return await db.query('siswa');
  }
  Future<int> insertSiswa(Map<String,dynamic> data) async {
    final db = await database;
    return await db.insert('siswa', data);
  }
  Future<int> updateSiswa(Map<String, dynamic> row) async {
    final db = await database;
    int id = row['id_siswa'];
    return await db.update(
      'siswa',
      row,
      where: 'id_siswa = ?',
      whereArgs: [id],
    );
  }
  Future<int> deleteSiswa(int id) async {
    final db = await database;
    return await db.delete(
      'siswa',
      where: 'id_siswa = ?',
      whereArgs: [id],
    );
  }
  // CRUD MATPEL
  Future<int> insertMatpel(Map<String, dynamic> row) async {
    final db = await database;
    return await db.insert('matpel', row);
  }
  Future<List<Map<String, dynamic>>> getAllMatpel() async {
    final db = await database;
    return await db.query('matpel');
  }
  Future<int> updateMatpel(Map<String, dynamic> row) async {
    final db = await database;
    int id = row['id_matpel'];
    return await db.update(
      'matpel',
      row,
      where: 'id_matpel = ?',
      whereArgs: [id],
    );
  }
  Future<int> deleteMatpel(int id) async {
    final db = await database;
    return await db.delete(
      'matpel',
      where: 'id_matpel = ?',
      whereArgs: [id],
    );
  }
  // CRUD UJIAN
  Future<int> insertUjian(Map<String, dynamic> row) async {
    final db = await database;
    return await db.insert('ujian', row);
  }
  Future<List<Map<String, dynamic>>> getAllUjian() async {
    final db = await database;
    return await db.rawQuery('''
  SELECT 
    ujian.id_ujian,
    ujian.nama_ujian,
    matpel.nama_matpel,
    ujian.tanggal,
    ujian.nama_ujian || ' - ' || matpel.nama_matpel AS ujian_full
  FROM ujian
  JOIN matpel 
  ON ujian.id_matpel = matpel.id_matpel
  ''');
  }
  Future<int> deleteUjian(int id) async {
    final db = await database;
    return await db.delete(
      'ujian',
      where: 'id_ujian = ?',
      whereArgs: [id],
    );
  }
  Future<List<Map<String, dynamic>>> ujianByTanggal(String tanggal) async {
    final db = await database;
    return await db.query(
      'ujian',
      where: 'tanggal = ?',
      whereArgs: [tanggal],
    );
  }
  // CRUD NILAI
  Future<int> insertNilai(Map<String, dynamic> row) async {
    final db = await database;
    int nilai = row['nilai'];
    row['status'] = nilai >= 75 ? "LULUS" : "TIDAK LULUS";
    return await db.insert('nilai_ujian', row);
  }
  Future<List<Map<String, dynamic>>> getAllNilai() async {
    final db = await database;
    return await db.rawQuery('''
    SELECT 
    siswa.nama_siswa,
    ujian.nama_ujian,
    nilai_ujian.nilai,
    nilai_ujian.status
    FROM nilai_ujian
    JOIN siswa
    ON siswa.id_siswa = nilai_ujian.id_siswa
    JOIN ujian
    ON ujian.id_ujian = nilai_ujian.id_ujian
    ''');
  }
  // QUERY LAPORAN
  Future<List<Map<String, dynamic>>> laporanPeserta() async {
    final db = await database;
    return await db.rawQuery('''
    SELECT 
    ujian.nama_ujian,
    matpel.nama_matpel,
    ujian.tanggal,
    COUNT(nilai_ujian.id_siswa) as jumlah_peserta
    FROM ujian
    JOIN matpel
    ON matpel.id_matpel = ujian.id_matpel
    LEFT JOIN nilai_ujian
    ON nilai_ujian.id_ujian = ujian.id_ujian
    GROUP BY ujian.id_ujian
    ''');
  }
  Future<List<Map<String, dynamic>>> jumlahLulus() async {
    final db = await database;
    return await db.rawQuery('''
    SELECT COUNT(DISTINCT id_siswa) as jumlah_lulus
    FROM nilai_ujian
    WHERE status='LULUS'
    ''');
  }
  Future<List<Map<String, dynamic>>> siswaTidakLulus() async {
    final db = await database;
    return await db.rawQuery('''
    SELECT 
    siswa.nama_siswa,
    matpel.nama_matpel
    FROM nilai_ujian
    JOIN siswa
    ON siswa.id_siswa = nilai_ujian.id_siswa
    JOIN ujian
    ON ujian.id_ujian = nilai_ujian.id_ujian
    JOIN matpel
    ON matpel.id_matpel = ujian.id_matpel
    WHERE status='TIDAK LULUS'
    ''');
  }
}