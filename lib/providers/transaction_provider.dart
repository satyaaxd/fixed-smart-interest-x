// lib/providers/transaction_provider.dart
// BUG FIXED: Was querying DB directly without going through repository.
// BUG FIXED: Was using 'date' column (old schema) — now uses 'start_date'.
// BUG FIXED: Interest calculation in addTx had no error handling.

import 'package:flutter/material.dart';
import 'package:smart_interest_x/data/models/transaction_model.dart';
import 'package:smart_interest_x/data/repositories/transaction_repository.dart';

class TransactionProvider with ChangeNotifier {
  final TransactionRepository _repo = TransactionRepository();

  List<TransactionModel> _items = [];
  bool _isLoading = false;

  List<TransactionModel> get items => _items;
  bool get isLoading => _isLoading;

  // Summary getters used by Dashboard
  double get totalLent => _items
      .where((tx) => tx.type == 'Given')
      .fold(0.0, (sum, tx) => sum + tx.amount);

  double get totalBorrowed => _items
      .where((tx) => tx.type == 'Taken')
      .fold(0.0, (sum, tx) => sum + tx.amount);

  double get totalInterestEarned => _items
      .where((tx) => tx.type == 'Given')
      .fold(0.0, (sum, tx) => sum + tx.interestTillToday);

  double get netBalance => totalLent - totalBorrowed;

  Future<void> fetchTxs() async {
    _isLoading = true;
    notifyListeners();
    try {
      _items = await _repo.getAllTransactions();
    } catch (e) {
      debugPrint('TransactionProvider.fetchTxs error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addTx(TransactionModel tx) async {
    try {
      await _repo.insertTransaction(tx);
      await fetchTxs();
    } catch (e) {
      debugPrint('TransactionProvider.addTx error: $e');
    }
  }

  Future<void> deleteTx(int id) async {
    try {
      await _repo.deleteTransaction(id);
      await fetchTxs();
    } catch (e) {
      debugPrint('TransactionProvider.deleteTx error: $e');
    }
  }
}
