// lib/screens/transactions/transactions_screen.dart
// BUG FIXED: Used tx.date — field is now tx.startDate (DateTime).

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/transaction_provider.dart';
import '../../data/models/transaction_model.dart';
import 'add_transaction_screen.dart';

class TransactionScreen extends StatelessWidget {
  const TransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F7F0),
      appBar: AppBar(
        title: const Text('All Transactions',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Consumer<TransactionProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.items.isEmpty) {
            return const Center(
              child: Text('No transactions yet.',
                  style: TextStyle(color: Colors.grey)),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.items.length,
            itemBuilder: (context, index) {
              final tx = provider.items[index];
              return _TxCard(tx: tx, provider: provider);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF0D2344),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
        ),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class _TxCard extends StatelessWidget {
  final TransactionModel tx;
  final TransactionProvider provider;
  const _TxCard({required this.tx, required this.provider});

  @override
  Widget build(BuildContext context) {
    final isGiven = tx.type == 'Given';
    // BUG FIXED: was tx.date.split('T') — now uses tx.startDate which is DateTime
    final dateStr =
        '${tx.startDate.day}/${tx.startDate.month}/${tx.startDate.year}';

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor:
                  isGiven ? Colors.green.shade50 : Colors.red.shade50,
              child: Icon(
                isGiven ? Icons.arrow_upward : Icons.arrow_downward,
                color: isGiven ? Colors.green : Colors.red,
                size: 18,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('₹${tx.amount.toStringAsFixed(2)}',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(
                    '${tx.rate}% ${tx.interestPeriod} • $dateStr',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  if (tx.notes != null && tx.notes!.isNotEmpty)
                    Text(tx.notes!,
                        style: const TextStyle(
                            fontSize: 11, color: Colors.black54)),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '+₹${tx.interestTillToday.toStringAsFixed(0)}',
                  style: TextStyle(
                      color: isGiven ? Colors.green : Colors.orange,
                      fontWeight: FontWeight.bold),
                ),
                Text('interest',
                    style:
                        const TextStyle(fontSize: 10, color: Colors.black38)),
                const SizedBox(height: 4),
                _StatusBadge(status: tx.status),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    switch (status) {
      case 'Settled':
        bg = Colors.green.shade50;
        fg = Colors.green.shade700;
        break;
      case 'Partial':
        bg = Colors.orange.shade50;
        fg = Colors.orange.shade700;
        break;
      default:
        bg = Colors.blue.shade50;
        fg = Colors.blue.shade700;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
          color: bg, borderRadius: BorderRadius.circular(6)),
      child: Text(status,
          style:
              TextStyle(color: fg, fontSize: 10, fontWeight: FontWeight.w600)),
    );
  }
}
