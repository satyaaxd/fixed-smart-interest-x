// lib/data/repositories/contact_repository.dart
// No significant bugs — minor cleanup only.

import 'package:smart_interest_x/data/database/db_helper.dart';

class ContactRepository {
  final DBHelper _dbHelper = DBHelper();

  Future<List<Map<String, dynamic>>> getAllContacts() async {
    final db = await _dbHelper.database;
    return await db.query('contacts', orderBy: 'name ASC');
  }

  Future<int> insertContact(String name, String mobile, String type) async {
    final db = await _dbHelper.database;
    return await db.insert('contacts', {
      'name': name,
      'mobile': mobile,
      'type': type,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<int> deleteContact(int id) async {
    final db = await _dbHelper.database;
    return await db.delete('contacts', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> updateContact(int id, String name, String mobile) async {
    final db = await _dbHelper.database;
    return await db.update(
      'contacts',
      {'name': name, 'mobile': mobile},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
