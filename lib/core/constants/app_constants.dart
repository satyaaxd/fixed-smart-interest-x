// lib/core/constants/app_constants.dart
class AppConstants {
  static const String dbName = 'smart_interest_x.db';
  static const int dbVersion = 1;

  static const String contactsTable = 'contacts';
  static const String transactionsTable = 'transactions';
  static const String paymentsTable = 'payments';

  static const String typeGiven = 'Given';
  static const String typeTaken = 'Taken';

  static const String periodMonthly = 'Monthly';
  static const String periodYearly = 'Yearly';

  static const String modeUPI = 'UPI';
  static const String modeBankTransfer = 'Bank Transfer';
  static const String modeCash = 'Cash';
  static const String modeOther = 'Other';

  static const String statusActive = 'Active';
  static const String statusPartial = 'Partial';
  static const String statusSettled = 'Settled';
}
