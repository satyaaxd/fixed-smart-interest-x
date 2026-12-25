// lib/data/models/contact_model.dart
// No major bugs — kept as-is, minor cleanup only.

class ContactModel {
  final int? id;
  final String name;
  final String mobile;
  final String? email;
  final String type; // 'Borrower' or 'Lender'
  final String createdAt;

  ContactModel({
    this.id,
    required this.name,
    required this.mobile,
    this.email,
    required this.type,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'mobile': mobile,
      'email': email,
      'type': type,
      'created_at': createdAt,
    };
  }

  factory ContactModel.fromMap(Map<String, dynamic> map) {
    return ContactModel(
      id: map['id'],
      name: map['name'],
      mobile: map['mobile'] ?? '',
      email: map['email'],
      type: map['type'] ?? 'Borrower',
      createdAt: map['created_at'] ?? DateTime.now().toIso8601String(),
    );
  }
}
