// lib/screens/payments/add_payment_screen.dart
// BUG FIXED: _submitPayment() had the actual save call commented out:
//            '// context.read<PaymentProvider>().addPayment(...)' — never saved anything.
// BUG FIXED: PaymentProvider.addPayment() now has proper named parameters.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/payment_provider.dart';
import '../../providers/transaction_provider.dart';
import '../../core/constants/app_constants.dart';

class AddPaymentScreen extends StatefulWidget {
  const AddPaymentScreen({super.key});

  @override
  State<AddPaymentScreen> createState() => _AddPaymentScreenState();
}

class _AddPaymentScreenState extends State<AddPaymentScreen> {
  final _amountCtrl = TextEditingController();
  int? _selectedTransactionId;
  String _mode = AppConstants.modeUPI;

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  Future<void> _submitPayment() async {
    if (_selectedTransactionId == null || _amountCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }
    final amount = double.tryParse(_amountCtrl.text.trim());
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Enter a valid amount')));
      return;
    }

    // BUG FIXED: This was commented out — now actually saves the payment.
    await context.read<PaymentProvider>().addPayment(
          transactionId: _selectedTransactionId!,
          amount: amount,
          mode: _mode,
        );

    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Payment recorded successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final txProvider = context.watch<TransactionProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF9F7F0),
      appBar: AppBar(
        title: const Text('Record Payment',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Select Transaction',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12)),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  isExpanded: true,
                  hint: const Text('Choose a transaction'),
                  value: _selectedTransactionId,
                  items: txProvider.items
                      .where((tx) => tx.status != AppConstants.statusSettled)
                      .map((tx) => DropdownMenuItem(
                            value: tx.id,
                            child: Text(
                                '₹${tx.amount} - ${tx.type} (${tx.status})'),
                          ))
                      .toList(),
                  onChanged: (val) =>
                      setState(() => _selectedTransactionId = val),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Payment Amount',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            TextField(
              controller: _amountCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: '₹ 0.00',
                prefixIcon: const Icon(Icons.currency_rupee, size: 18),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Payment Mode',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: [
                AppConstants.modeUPI,
                AppConstants.modeBankTransfer,
                AppConstants.modeCash,
                AppConstants.modeOther,
              ].map((m) {
                final selected = _mode == m;
                return ChoiceChip(
                  label: Text(m),
                  selected: selected,
                  onSelected: (_) => setState(() => _mode = m),
                  selectedColor: const Color(0xFF0D2344),
                  labelStyle: TextStyle(
                      color: selected ? Colors.white : Colors.black87),
                );
              }).toList(),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _submitPayment,
                child: const Text('Confirm Payment',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
