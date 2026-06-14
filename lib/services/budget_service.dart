import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/budget_transaction.dart';

/// Handles reading and writing the signed-in user's budget transactions.
///
/// Data layout in Firestore:
///   users/{uid}/transactions/{transactionId}
class BudgetService {
  BudgetService._();
  static final BudgetService instance = BudgetService._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String get _uid {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw StateError('No signed-in user.');
    }
    return user.uid;
  }

  DocumentReference<Map<String, dynamic>> get _userDoc =>
      _db.collection('users').doc(_uid);

  CollectionReference<Map<String, dynamic>> get _transactions =>
      _userDoc.collection('transactions');

  /// Live stream of the user's weekly budget (null if not set yet).
  Stream<double?> watchBudget() {
    return _userDoc.snapshots().map((doc) {
      if (!doc.exists) return null;
      final data = doc.data();
      if (data == null) return null;
      final weekly = data['weeklyBudget'] as num?;
      if (weekly != null) return weekly.toDouble();
      final monthly = data['monthlyBudget'] as num?;
      if (monthly != null) return monthly.toDouble();
      return null;
    });
  }

  /// Sets (or clears) the weekly budget.
  Future<void> setBudget(double? amount) async {
    if (amount == null) {
      await _userDoc.set(
        {'weeklyBudget': FieldValue.delete()},
        SetOptions(merge: true),
      );
      return;
    }
    await _userDoc.set(
      {'weeklyBudget': amount},
      SetOptions(merge: true),
    );
  }

  /// Live stream of all transactions, newest first.
  Stream<List<BudgetTransaction>> watchTransactions() {
    return _transactions
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map(BudgetTransaction.fromDoc).toList());
  }

  Future<void> addTransaction({
    required String title,
    required double amount,
    required bool isExpense,
    required String category,
    required DateTime date,
  }) {
    return _transactions.add({
      'title': title,
      'amount': amount,
      'isExpense': isExpense,
      'category': category,
      'date': Timestamp.fromDate(date),
    });
  }

  Future<void> deleteTransaction(String id) {
    return _transactions.doc(id).delete();
  }

  Future<void> updateTransaction({
    required String id,
    required String title,
    required double amount,
    required bool isExpense,
    required String category,
    required DateTime date,
  }) {
    return _transactions.doc(id).update({
      'title': title,
      'amount': amount,
      'isExpense': isExpense,
      'category': category,
      'date': Timestamp.fromDate(date),
    });
  }
}
