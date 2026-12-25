// lib/data/models/transaction_model.dart
// BUG FIXED: TransactionModel was missing contact_id, interestPeriod, startDate,
//            dueDate, notes, status, createdAt — fields that exist in the DB schema
//            and are used by other screens. Added them all.
// BUG FIXED: 'date' field renamed to 'startDate' to match DB column 'start_date'.
//            Old code used tx.date.split('T') in analytics — now uses tx.startDate.

class TransactionModel {
  final int? id;
  final int? contactId;
  final double amount;
  final String type; // 'Given' or 'Taken'
  final double rate;
  final String interestPeriod; // 'Monthly' or 'Yearly'
  final DateTime startDate;
  final DateTime? dueDate;
  final String? notes;
  final String status; // 'Active', 'Partial', 'Settled'
  final String createdAt;

  TransactionModel({
    this.id,
    this.contactId,
    required this.amount,
    required this.type,
    required this.rate,
    this.interestPeriod = 'Yearly',
    required this.startDate,
    this.dueDate,
    this.notes,
    this.status = 'Active',
    String? createdAt,
  }) : createdAt = createdAt ?? DateTime.now().toIso8601String();

  Map<String, dynamic> toMap() {
    return {
      'contact_id': contactId,
      'amount': amount,
      'type': type,
      'rate': rate,
      'interest_period': interestPeriod,
      'start_date': startDate.toIso8601String(),
      'due_date': dueDate?.toIso8601String(),
      'notes': notes,
      'status': status,
      'created_at': createdAt,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'],
      contactId: map['contact_id'],
      amount: (map['amount'] as num).toDouble(),
      type: map['type'] ?? 'Given',
      rate: (map['rate'] as num).toDouble(),
      interestPeriod: map['interest_period'] ?? 'Yearly',
      startDate: DateTime.parse(map['start_date'] ?? map['date'] ?? DateTime.now().toIso8601String()),
      dueDate: map['due_date'] != null ? DateTime.tryParse(map['due_date']) : null,
      notes: map['notes'],
      status: map['status'] ?? 'Active',
      createdAt: map['created_at'] ?? DateTime.now().toIso8601String(),
    );
  }

  // Calculates Simple Interest up to today
  double get interestTillToday {
    final days = DateTime.now().difference(startDate).inDays;
    double time = interestPeriod == 'Monthly'
        ? days / 30 / 12 // months / 12 to get years
        : days / 365;
    return (amount * rate * time) / 100;
  }

  // Total amount payable/receivable
  double get totalPayable => amount + interestTillToday;
}
