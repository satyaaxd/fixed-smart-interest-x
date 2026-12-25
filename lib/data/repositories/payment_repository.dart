// lib/data/repositories/payment_repository.dart
// BUG FIXED: This file was completely empty in the original project.
//            Implemented full CRUD for payments.

import 'package:smart_interest_x/data/database/db_helper.dart';
import 'package:smart_interest_x/data/models/payment_model.dart';

class PaymentRepository {
  final DBHelper _dbHelper = DBHelper();

  Future<List<PaymentModel>> getPaymentsByTransaction(int transactionId) async {
    final db = await _dbHelper.database;
    final maps = await db.query(
      'payments',
      where: 'transaction_id = ?',
      whereArgs: [transactionId],
      orderBy: 'payment_date DESC',
    );
    return maps.map((m) => PaymentModel.fromMap(m)).toList();
  }

  Future<int> insertPayment(PaymentModel payment) async {
    final db = await _dbHelper.database;
    return await db.insert('payments', payment.toMap());
  }

  Future<double> getTotalPaidForTransaction(int transactionId) async {
    final db = await _dbHelper.database;
    final result = await db.rawQuery(
      'SELECT SUM(amount_paid) as total FROM payments WHERE transaction_id = ?',
      [transactionId],
    );
    return (result.first['total'] as num?)?.toDouble() ?? 0.0;
  }

  Future<int> deletePayment(int id) async {
    final db = await _dbHelper.database;
    return await db.delete('payments', where: 'id = ?', whereArgs: [id]);
  }
}
