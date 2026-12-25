// lib/main.dart
// No changes needed — was already correct.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/transaction_provider.dart';
import 'providers/contact_provider.dart';
import 'providers/payment_provider.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => TransactionProvider()..fetchTxs(),
        ),
        ChangeNotifierProvider(
          create: (_) => ContactProvider()..fetchContacts(),
        ),
        ChangeNotifierProvider(
          create: (_) => PaymentProvider(),
        ),
      ],
      child: const SmartInterestApp(),
    ),
  );
}
