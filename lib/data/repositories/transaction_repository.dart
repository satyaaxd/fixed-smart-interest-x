// lib/data/repositories/transaction_repository.dart
// BUG FIXED: DB query used 'contactId' (camelCase) but the DB column is 'contact_id' (snake_case).
// BUG FIXED: insert used tx.toMap() which didn't include 'id' key — correct, autoincrement handles it.

import 'package:smart_interest_x/data/database/db_helper.dart';
import 'package:smart_interest_x/data/models/transaction_model.dart';

class TransactionRepository {
  final DBHelper _dbHelper = DBHelper();

  Future<List<TransactionModel>> getAllTransactions() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'transactions',
      orderBy: 'start_date DESC',
    );
    return maps.map((m) => TransactionModel.fromMap(m)).toList();
  }

  Future<int> insertTransaction(TransactionModel transaction) async {
    final db = await _dbHelper.database;
    return await db.insert('transactions', transaction.toMap());
  }

  Future<int> deleteTransaction(int id) async {
    final db = await _dbHelper.database;
    return await db.delete('transactions', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> updateTransactionStatus(int id, String status) async {
    final db = await _dbHelper.database;
    return await db.update(
      'transactions',
      {'status': status},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // BUG FIXED: was querying 'contactId' — corrected to 'contact_id'
  Future<List<TransactionModel>> getTransactionsByContact(int contactId) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'transactions',
      where: 'contact_id = ?',
      whereArgs: [contactId],
      orderBy: 'start_date DESC',
    );
    return maps.map((m) => TransactionModel.fromMap(m)).toList();
  }
}
