// lib/data/models/payment_model.dart
// No major bugs — kept as-is.

class PaymentModel {
  final int? id;
  final int transactionId;
  final double amountPaid;
  final String paymentDate;
  final String mode;
  final String? proofPath;
  final String createdAt;

  PaymentModel({
    this.id,
    required this.transactionId,
    required this.amountPaid,
    required this.paymentDate,
    required this.mode,
    this.proofPath,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'transaction_id': transactionId,
      'amount_paid': amountPaid,
      'payment_date': paymentDate,
      'mode': mode,
      'proof_path': proofPath,
      'created_at': createdAt,
    };
  }

  factory PaymentModel.fromMap(Map<String, dynamic> map) {
    return PaymentModel(
      id: map['id'],
      transactionId: map['transaction_id'],
      amountPaid: (map['amount_paid'] as num).toDouble(),
      paymentDate: map['payment_date'],
      mode: map['mode'],
      proofPath: map['proof_path'],
      createdAt: map['created_at'],
    );
  }
}
