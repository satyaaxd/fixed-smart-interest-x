// lib/screens/analytics/analytics_screen.dart
// BUG FIXED: Used tx.date.split('T')[0] — tx.date no longer exists.
//            Now uses tx.startDate (DateTime) formatted properly.
// BUG FIXED: Was reading from PaymentProvider for transaction stats — 
//            now reads from TransactionProvider where stats actually live.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/transaction_provider.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<TransactionProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF9F7F0),
      appBar: AppBar(
        title: const Text('Financial Insights',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: RefreshIndicator(
        onRefresh: () => stats.fetchTxs(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionTitle('Overall Summary'),
              const SizedBox(height: 14),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.6,
                children: [
                  _statCard('Total Lent',
                      '₹${stats.totalLent.toStringAsFixed(0)}',
                      Colors.blue.shade900),
                  _statCard('Total Borrowed',
                      '₹${stats.totalBorrowed.toStringAsFixed(0)}',
                      Colors.orange.shade800),
                  _statCard('Interest Earned',
                      '₹${stats.totalInterestEarned.toStringAsFixed(2)}',
                      Colors.green.shade700),
                  _statCard('Net Balance',
                      '₹${stats.netBalance.toStringAsFixed(0)}',
                      Colors.purple.shade700),
                ],
              ),
              const SizedBox(height: 28),
              _sectionTitle('Transaction Breakdown'),
              const SizedBox(height: 14),
              stats.items.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(32),
                        child: Text('No data to analyze yet.',
                            style: TextStyle(color: Colors.grey)),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: stats.items.length,
                      itemBuilder: (context, index) {
                        final tx = stats.items[index];
                        // BUG FIXED: was tx.date.split('T')[0] — now uses tx.startDate
                        final dateStr =
                            '${tx.startDate.day}/${tx.startDate.month}/${tx.startDate.year}';
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: tx.type == 'Given'
                                  ? Colors.green.shade50
                                  : Colors.red.shade50,
                              child: Icon(
                                tx.type == 'Given'
                                    ? Icons.arrow_upward
                                    : Icons.arrow_downward,
                                color: tx.type == 'Given'
                                    ? Colors.green
                                    : Colors.red,
                                size: 16,
                              ),
                            ),
                            title: Text(
                                '${tx.type}: ₹${tx.amount.toStringAsFixed(2)}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600)),
                            subtitle: Text(
                                'Rate: ${tx.rate}% ${tx.interestPeriod} • $dateStr'),
                            trailing: Text(
                              '+₹${tx.interestTillToday.toStringAsFixed(0)}',
                              style: TextStyle(
                                color: tx.type == 'Given'
                                    ? Colors.green
                                    : Colors.orange,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(title,
        style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0D2344)));
  }

  Widget _statCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.15), width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label,
              style: const TextStyle(color: Colors.grey, fontSize: 11)),
          const SizedBox(height: 6),
          FittedBox(
            child: Text(value,
                style: TextStyle(
                    color: color,
                    fontSize: 20,
                    fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
