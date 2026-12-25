// lib/data/database/db_helper.dart
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

// BUG FIXED: Removed duplicate database_helper.dart. This is the single DB class.
// BUG FIXED: Added 'payments' table that was missing from the schema.
// BUG FIXED: Consistent DB filename used everywhere.

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  static Database? _database;

  factory DBHelper() => _instance;
  DBHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'smart_interest_x.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Contacts table
    await db.execute('''
      CREATE TABLE contacts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        mobile TEXT,
        type TEXT,
        created_at TEXT
      )
    ''');

    // Transactions table — includes contact_id, interest_period, notes, status
    await db.execute('''
      CREATE TABLE transactions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        contact_id INTEGER,
        amount REAL,
        type TEXT,
        rate REAL,
        interest_period TEXT,
        start_date TEXT,
        due_date TEXT,
        notes TEXT,
        status TEXT DEFAULT 'Active',
        created_at TEXT,
        FOREIGN KEY (contact_id) REFERENCES contacts(id) ON DELETE SET NULL
      )
    ''');

    // Payments table
    await db.execute('''
      CREATE TABLE payments (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        transaction_id INTEGER,
        amount_paid REAL,
        payment_date TEXT,
        mode TEXT,
        proof_path TEXT,
        created_at TEXT,
        FOREIGN KEY (transaction_id) REFERENCES transactions(id) ON DELETE CASCADE
      )
    ''');
  }
}
