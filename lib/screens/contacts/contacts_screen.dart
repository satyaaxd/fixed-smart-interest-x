// lib/screens/contacts/contacts_screen.dart
// BUG FIXED: dashboard_screen.dart imported 'contact_screen.dart' but this file
//            is 'contacts_screen.dart'. The class is named ContactScreen — no change needed here,
//            the dashboard import path was the bug (fixed in dashboard_screen.dart).

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/contact_provider.dart';
import 'add_contact_screen.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final contactProvider = Provider.of<ContactProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F7F0),
      appBar: AppBar(
        title: const Text('Contacts',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: contactProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : contactProvider.contacts.isEmpty
              ? const Center(
                  child: Text('No contacts yet. Tap + to add.',
                      style: TextStyle(color: Colors.grey)))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: contactProvider.contacts.length,
                  itemBuilder: (context, index) {
                    final c = contactProvider.contacts[index];
                    final name = (c['name'] ?? 'U') as String;
                    final type = (c['type'] ?? 'Borrower') as String;
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: type == 'Borrower'
                              ? Colors.blue.shade900
                              : Colors.orange.shade700,
                          child: Text(
                            name[0].toUpperCase(),
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        title: Text(name,
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(c['mobile'] ?? 'No number'),
                        trailing: Chip(
                          label: Text(type,
                              style: const TextStyle(fontSize: 11)),
                          padding: EdgeInsets.zero,
                          backgroundColor: type == 'Borrower'
                              ? Colors.blue.shade50
                              : Colors.orange.shade50,
                        ),
                        onLongPress: () {
                          final id = c['id'] as int?;
                          if (id != null) {
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text('Delete Contact?'),
                                content: Text(
                                    'Are you sure you want to delete $name?'),
                                actions: [
                                  TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text('Cancel')),
                                  TextButton(
                                    onPressed: () {
                                      contactProvider.deleteContact(id);
                                      Navigator.pop(context);
                                    },
                                    child: const Text('Delete',
                                        style: TextStyle(color: Colors.red)),
                                  ),
                                ],
                              ),
                            );
                          }
                        },
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF0D2344),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddContactScreen()),
        ),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
