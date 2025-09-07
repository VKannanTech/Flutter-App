import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import '../models/transaction.dart';

class TransactionProvider with ChangeNotifier {
  List<Transaction> _pending = [];
  List<Transaction> _completed = [];
  List<Transaction> _flagged = [];
  List<Map<String, dynamic>> _history = []; // For undo

  List<Transaction> get pending => _pending;
  List<Transaction> get completed => _completed;
  List<Transaction> get flagged => _flagged;

  int get totalTransactions => _pending.length + _completed.length + _flagged.length;
  int get pendingCount => _pending.length;
  int get completedCount => _completed.length;
  double get totalAmount => _pending.isNotEmpty
      ? _pending.map((t) => t.amount).reduce((a, b) => a + b)
      : 0.0 +
      (_completed.isNotEmpty
          ? _completed.map((t) => t.amount).reduce((a, b) => a + b)
          : 0.0) +
      (_flagged.isNotEmpty
          ? _flagged.map((t) => t.amount).reduce((a, b) => a + b)
          : 0.0);
  double get pendingAmount => _pending.isNotEmpty
      ? _pending.map((t) => t.amount).reduce((a, b) => a + b)
      : 0.0;
  double get completedAmount => _completed.isNotEmpty
      ? _completed.map((t) => t.amount).reduce((a, b) => a + b)
      : 0.0;

  TransactionProvider() {
    _loadTransactions();
  }

  Future<void> _loadTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    final savedData = prefs.getString('transactions');

    if (savedData != null) {
      final Map<String, dynamic> data = jsonDecode(savedData);
      _pending = (data['pending'] as List)
          .map((item) => Transaction.fromJson(item))
          .toList();
      _completed = (data['completed'] as List)
          .map((item) => Transaction.fromJson(item))
          .toList();
      _flagged = (data['flagged'] as List)
          .map((item) => Transaction.fromJson(item))
          .toList();
    } else {
      final String jsonString =
      await rootBundle.loadString('assets/transactions.json');
      final List<dynamic> jsonData = jsonDecode(jsonString);
      _pending = jsonData
          .map((item) => Transaction.fromJson(item))
          .where((t) => t.status == 'Pending')
          .toList();
      _completed = jsonData
          .map((item) => Transaction.fromJson(item))
          .where((t) => t.status == 'Completed')
          .toList();
      _flagged = jsonData
          .map((item) => Transaction.fromJson(item))
          .where((t) => t.status == 'Flagged for Review')
          .toList();
      _saveTransactions();
    }
    notifyListeners();
  }

  void moveTransaction(Transaction transaction, String newStatus) {
    if (transaction.status == newStatus) return;

    _history.add({
      'transaction': transaction.toJson(),
      'oldStatus': transaction.status,
      'newStatus': newStatus,
    });

    if (transaction.status == 'Pending') {
      _pending.remove(transaction);
    } else if (transaction.status == 'Completed') {
      _completed.remove(transaction);
    } else if (transaction.status == 'Flagged for Review') {
      _flagged.remove(transaction);
    }

    transaction.status = newStatus;
    if (newStatus == 'Pending') {
      _pending.add(transaction);
    } else if (newStatus == 'Completed') {
      _completed.add(transaction);
    } else if (newStatus == 'Flagged for Review') {
      _flagged.add(transaction);
    }

    _saveTransactions();
    notifyListeners();
  }

  void undoLastAction() {
    if (_history.isEmpty) return;

    final lastAction = _history.removeLast();
    final transaction = Transaction.fromJson(lastAction['transaction']);
    final oldStatus = lastAction['oldStatus'];
    final newStatus = lastAction['newStatus'];

    if (newStatus == 'Pending') {
      _pending.remove(transaction);
    } else if (newStatus == 'Completed') {
      _completed.remove(transaction);
    } else if (newStatus == 'Flagged for Review') {
      _flagged.remove(transaction);
    }

    transaction.status = oldStatus;
    if (oldStatus == 'Pending') {
      _pending.add(transaction);
    } else if (oldStatus == 'Completed') {
      _completed.add(transaction);
    } else if (oldStatus == 'Flagged for Review') {
      _flagged.add(transaction);
    }

    _saveTransactions();
    notifyListeners();
  }

  void sortTransactions(String status, bool ascending) {
    if (status == 'Pending') {
      _pending.sort((a, b) => ascending
          ? a.amount.compareTo(b.amount)
          : b.amount.compareTo(a.amount));
    } else if (status == 'Completed') {
      _completed.sort((a, b) => ascending
          ? a.amount.compareTo(b.amount)
          : b.amount.compareTo(a.amount));
    } else if (status == 'Flagged for Review') {
      _flagged.sort((a, b) => ascending
          ? a.amount.compareTo(b.amount)
          : b.amount.compareTo(a.amount));
    }
    _saveTransactions();
    notifyListeners();
  }

  Future<void> _saveTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    final data = {
      'pending': _pending.map((t) => t.toJson()).toList(),
      'completed': _completed.map((t) => t.toJson()).toList(),
      'flagged': _flagged.map((t) => t.toJson()).toList(),
    };
    await prefs.setString('transactions', jsonEncode(data));
  }
}