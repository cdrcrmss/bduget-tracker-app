import 'package:cloud_firestore/cloud_firestore.dart';

/// A single income or expense entry in the user's budget.
class BudgetTransaction {
  final String id;
  final String title;
  final double amount;
  final bool isExpense;
  final String category;
  final DateTime date;

  const BudgetTransaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.isExpense,
    required this.category,
    required this.date,
  });

  /// Signed value: negative for expenses, positive for income.
  double get signedAmount => isExpense ? -amount : amount;

  factory BudgetTransaction.fromDoc(
      DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    return BudgetTransaction(
      id: doc.id,
      title: (data['title'] as String?) ?? 'Untitled',
      amount: (data['amount'] as num?)?.toDouble() ?? 0,
      isExpense: (data['isExpense'] as bool?) ?? true,
      category: (data['category'] as String?) ?? 'Other',
      date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'amount': amount,
      'isExpense': isExpense,
      'category': category,
      'date': Timestamp.fromDate(date),
    };
  }
}

/// Categories offered when adding a transaction.
const List<String> kExpenseCategories = [
  'Food',
  'Transport',
  'Shopping',
  'Bills',
  'Entertainment',
  'Health',
  'Other',
];

const List<String> kIncomeCategories = [
  'Salary',
  'Allowance',
  'Gift',
  'Business',
  'Other',
];
