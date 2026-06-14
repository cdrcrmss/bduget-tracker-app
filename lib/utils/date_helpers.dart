import '../models/budget_transaction.dart';
import 'formatting.dart';

/// Returns true if [a] and [b] fall in the same calendar week (Mon–Sun).
bool isSameWeek(DateTime a, DateTime b) {
  return weekStart(a) == weekStart(b);
}

DateTime weekStart(DateTime d) {
  final local = DateTime(d.year, d.month, d.day);
  return local.subtract(Duration(days: local.weekday - 1));
}

/// Human-readable range for the week containing [now], e.g. "Jun 9 – Jun 15".
String formatWeekRange(DateTime now) {
  final start = weekStart(now);
  final end = start.add(const Duration(days: 6));
  return '${formatDate(start)} – ${formatDate(end)}';
}

/// Total expense amount for the current week from [transactions].
double weekSpent(Iterable<BudgetTransaction> transactions, DateTime now) {
  var total = 0.0;
  for (final t in transactions) {
    if (t.isExpense && isSameWeek(t.date, now)) {
      total += t.amount;
    }
  }
  return total;
}
