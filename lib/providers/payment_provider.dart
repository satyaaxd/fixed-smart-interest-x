// lib/providers/payment_provider.dart
// BUG FIXED: Wrong import path 'data/repository/' → 'data/repositories/' (plural).
// BUG FIXED: Was importing TransactionRepository into PaymentProvider — wrong.
//            PaymentProvider should use PaymentRepository for payment operations.
//            Transaction stats belong in TransactionProvider. Separated concerns.

import 'package:flutter/material.dart';
import 'package:smart_interest_x/data/models/payment_model.dart';
import 'package:smart_interest_x/data/repositories/payment_repository.dart';

class PaymentProvider with ChangeNotifier {
  final PaymentRepository _repo = PaymentRepository();

  List<PaymentModel> _payments = [];
  bool _isLoading = false;

  List<PaymentModel> get payments => _payments;
  bool get isLoading => _isLoading;

  Future<void> loadPaymentsForTransaction(int transactionId) async {
    _isLoading = true;
    notifyListeners();
    try {
      _payments = await _repo.getPaymentsByTransaction(transactionId);
    } catch (e) {
      debugPrint('PaymentProvider.loadPayments error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addPayment({
    required int transactionId,
    required double amount,
    required String mode,
  }) async {
    final payment = PaymentModel(
      transactionId: transactionId,
      amountPaid: amount,
      paymentDate: DateTime.now().toIso8601String(),
      mode: mode,
      createdAt: DateTime.now().toIso8601String(),
    );
    try {
      await _repo.insertPayment(payment);
      await loadPaymentsForTransaction(transactionId);
    } catch (e) {
      debugPrint('PaymentProvider.addPayment error: $e');
    }
  }

  Future<double> getTotalPaid(int transactionId) async {
    return await _repo.getTotalPaidForTransaction(transactionId);
  }
}
