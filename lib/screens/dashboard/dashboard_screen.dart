// lib/screens/dashboard/dashboard_screen.dart
// BUG FIXED: Imported '../contacts/contact_screen.dart' — file is 'contacts_screen.dart'.
//            This caused a compile-time "file not found" error.
// BUG FIXED: Used TransactionProvider for balance stats instead of PaymentProvider
//            (which was duplicating analytics logic incorrectly).

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/transaction_provider.dart';
import '../transactions/add_transaction_screen.dart';
import '../transactions/transactions_screen.dart';
import '../contacts/contacts_screen.dart';
import '../analytics/analytics_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final txProvider = context.watch<TransactionProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF9F7F0),
      appBar: AppBar(
        title: const Text('SmartInterestX',
            style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.people_alt_outlined),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const ContactScreen())),
          ),
          IconButton(
            icon: const Icon(Icons.bar_chart_rounded),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const AnalyticsScreen())),
          ),
        ],
      ),
      body: txProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () => txProvider.fetchTxs(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBalanceCard(txProvider),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: _actionButton(
                            context,
                            'Add Loan',
                            Icons.add_chart,
                            const AddTransactionScreen(),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _actionButton(
                            context,
                            'All Loans',
                            Icons.list_alt,
                            const TransactionScreen(),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Text('Recent Transactions',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 12),
                    if (txProvider.items.isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: Text('No transactions yet.\nTap "Add Loan" to start.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey)),
                        ),
                      )
                    else
                      ...txProvider.items.take(5).map((tx) => _txTile(tx)),
                  ],
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF0D2344),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
        ).then((_) => txProvider.fetchTxs()),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildBalanceCard(TransactionProvider provider) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF0D2344),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Text('Net Balance',
              style: TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 6),
          Text(
            '₹${provider.netBalance.toStringAsFixed(2)}',
            style: const TextStyle(
                color: Colors.white, fontSize: 34, fontWeight: FontWeight.bold),
          ),
          const Divider(color: Colors.white24, height: 28),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _subStat('Lent', '₹${provider.totalLent.toStringAsFixed(0)}',
                  Colors.greenAccent),
              _subStat(
                  'Borrowed',
                  '₹${provider.totalBorrowed.toStringAsFixed(0)}',
                  Colors.orangeAccent),
              _subStat(
                  'Interest',
                  '₹${provider.totalInterestEarned.toStringAsFixed(0)}',
                  Colors.lightBlueAccent),
            ],
          ),
        ],
      ),
    );
  }

  Widget _subStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(label,
            style: const TextStyle(color: Colors.white60, fontSize: 11)),
        const SizedBox(height: 2),
        Text(value,
            style: TextStyle(
                color: color, fontWeight: FontWeight.bold, fontSize: 15)),
      ],
    );
  }

  Widget _actionButton(
      BuildContext context, String label, IconData icon, Widget screen) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: () =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
      icon: Icon(icon, size: 18),
      label: Text(label),
    );
  }

  Widget _txTile(tx) {
    final bool isGiven = tx.type == 'Given';
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isGiven ? Colors.green.shade50 : Colors.red.shade50,
          child: Icon(
            isGiven ? Icons.arrow_upward : Icons.arrow_downward,
            color: isGiven ? Colors.green : Colors.red,
            size: 18,
          ),
        ),
        title: Text('₹${tx.amount.toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${tx.type} • ${tx.rate}% • ${tx.status}'),
        trailing: Text(
          '₹${tx.interestTillToday.toStringAsFixed(0)}\ninterest',
          textAlign: TextAlign.right,
          style: TextStyle(
              fontSize: 11,
              color: isGiven ? Colors.green : Colors.red,
              fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
