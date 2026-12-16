import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/berita_model.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'untag_jakarta.db');
    
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE berita(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        judul TEXT NOT NULL,
        isi TEXT NOT NULL,
        tanggal TEXT NOT NULL,
        kategori TEXT NOT NULL,
        latitude REAL,
        longitude REAL
      )
    ''');

    await db.execute('''
      CREATE TABLE unit_kampus(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        deskripsi TEXT,
        latitude REAL,
        longitude REAL
      )
    ''');

    // Insert data unit kampus Untag Jakarta
    await _insertUntagData(db);
  }

  Future<void> _insertUntagData(Database db) async {
    // Unit kampus Untag Jakarta dengan koordinat
    List<Map<String, dynamic>> units = [
      {
        'nama': 'Rektorat Untag',
        'deskripsi': 'Gedung Administrasi Utama',
        'latitude': -6.1386,
        'longitude': 106.8900,
      },
      {
        'nama': 'Fakultas Teknik',
        'deskripsi': 'Teknik Informatika & Industri',
        'latitude': -6.1390,
        'longitude': 106.8902,
      },
      {
        'nama': 'Fakultas Ekonomi',
        'deskripsi': 'Akuntansi & Manajemen',
        'latitude': -6.1388,
        'longitude': 106.8908,
      },
      {
        'nama': 'Perpustakaan Pusat',
        'deskripsi': 'Perpustakaan Universitas',
        'latitude': -6.1392,
        'longitude': 106.8904,
      },
      {
        'nama': 'Laboratorium Komputer',
        'deskripsi': 'Lab IT & Programming',
        'latitude': -6.1391,
        'longitude': 106.8906,
      },
      {
        'nama': 'Gedung Kuliah A',
        'deskripsi': 'Ruang Kuliah Utama',
        'latitude': -6.1389,
        'longitude': 106.8903,
      },
      {
        'nama': 'UKM Olahraga',
        'deskripsi': 'Basket, Futsal, Badminton',
        'latitude': -6.1393,
        'longitude': 106.8901,
      },
      {
        'nama': 'Kantin Kampus',
        'deskripsi': 'Area Makan & Nongkrong',
        'latitude': -6.1387,
        'longitude': 106.8905,
      },
    ];

    for (var unit in units) {
      await db.insert('unit_kampus', unit);
    }

    // Sample berita Untag Jakarta
    List<Map<String, dynamic>> sampleBerita = [
      {
        'judul': 'Pengumuman Wisuda Periode Februari 2026',
        'isi': 'Wisuda Sarjana Universitas 17 Agustus 1945 Jakarta akan dilaksanakan pada tanggal 25 Februari 2026 di Auditorium Utama. Para wisudawan diharap hadir 30 menit sebelum acara.',
        'tanggal': DateTime(2026, 2, 1).toIso8601String(),
        'kategori': 'Pengumuman',
        'latitude': -6.1386,
        'longitude': 106.8900,
      },
      {
        'judul': 'Seminar Nasional Teknologi 4.0',
        'isi': 'Fakultas Teknik menyelenggarakan seminar nasional tentang perkembangan teknologi industri 4.0 dengan pembicara dari perusahaan ternama. Acara gratis untuk mahasiswa Untag.',
        'tanggal': DateTime(2026, 2, 5).toIso8601String(),
        'kategori': 'Acara',
        'latitude': -6.1390,
        'longitude': 106.8902,
      },
      {
        'judul': 'Mahasiswa Untag Juara Hackathon Nasional',
        'isi': 'Tim mahasiswa Teknik Informatika berhasil meraih juara 1 dalam kompetisi Hackathon Nasional 2026. Prestasi membanggakan untuk Universitas 17 Agustus 1945 Jakarta.',
        'tanggal': DateTime(2026, 2, 3).toIso8601String(),
        'kategori': 'Prestasi',
        'latitude': null,
        'longitude': null,
      },
      {
        'judul': 'Pendaftaran Beasiswa 2026 Dibuka',
        'isi': 'Universitas membuka pendaftaran beasiswa untuk mahasiswa berprestasi dan kurang mampu. Periode pendaftaran 1-28 Februari 2026. Syarat: IPK min 3.0.',
        'tanggal': DateTime(2026, 2, 2).toIso8601String(),
        'kategori': 'Pengumuman',
        'latitude': null,
        'longitude': null,
      },
      {
        'judul': 'Workshop Kewirausahaan Mahasiswa',
        'isi': 'Fakultas Ekonomi mengadakan workshop kewirausahaan untuk mempersiapkan mahasiswa menjadi entrepreneur muda. Daftar di departemen Fakultas Ekonomi.',
        'tanggal': DateTime(2026, 2, 4).toIso8601String(),
        'kategori': 'Acara',
        'latitude': -6.1388,
        'longitude': 106.8908,
      },
    ];

    for (var berita in sampleBerita) {
      await db.insert('berita', berita);
    }
  }

  // ========== CRUD BERITA ==========
  
  Future<int> insertBerita(Berita berita) async {
    Database db = await database;
    return await db.insert('berita', berita.toMap());
  }

  Future<List<Berita>> getAllBerita() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query('berita', orderBy: 'tanggal DESC');
    return List.generate(maps.length, (i) => Berita.fromMap(maps[i]));
  }

  Future<Berita?> getBerita(int id) async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query(
      'berita',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) return Berita.fromMap(maps.first);
    return null;
  }

  Future<int> updateBerita(Berita berita) async {
    Database db = await database;
    return await db.update(
      'berita',
      berita.toMap(),
      where: 'id = ?',
      whereArgs: [berita.id],
    );
  }

  Future<int> deleteBerita(int id) async {
    Database db = await database;
    return await db.delete('berita', where: 'id = ?', whereArgs: [id]);
  }

  // ========== UNIT KAMPUS ==========
  
  Future<List<Map<String, dynamic>>> getAllUnit() async {
    Database db = await database;
    return await db.query('unit_kampus');
  }

  Future<List<Berita>> filterByKategori(String kategori) async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query(
      'berita',
      where: 'kategori = ?',
      whereArgs: [kategori],
      orderBy: 'tanggal DESC',
    );
    return List.generate(maps.length, (i) => Berita.fromMap(maps[i]));
  }
}