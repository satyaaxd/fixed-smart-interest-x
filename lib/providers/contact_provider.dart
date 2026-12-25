// lib/providers/contact_provider.dart
// BUG FIXED: Was querying DB directly — now uses ContactRepository pattern.
// BUG FIXED: deleteContact was missing from the provider.

import 'package:flutter/material.dart';
import 'package:smart_interest_x/data/repositories/contact_repository.dart';

class ContactProvider with ChangeNotifier {
  final ContactRepository _repo = ContactRepository();

  List<Map<String, dynamic>> _contacts = [];
  bool _isLoading = false;

  List<Map<String, dynamic>> get contacts => _contacts;
  bool get isLoading => _isLoading;

  Future<void> fetchContacts() async {
    _isLoading = true;
    notifyListeners();
    try {
      _contacts = await _repo.getAllContacts();
    } catch (e) {
      debugPrint('ContactProvider.fetchContacts error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addContact(String name, String mobile, String type) async {
    try {
      await _repo.insertContact(name, mobile, type);
      await fetchContacts();
    } catch (e) {
      debugPrint('ContactProvider.addContact error: $e');
    }
  }

  Future<void> deleteContact(int id) async {
    try {
      await _repo.deleteContact(id);
      await fetchContacts();
    } catch (e) {
      debugPrint('ContactProvider.deleteContact error: $e');
    }
  }
}
