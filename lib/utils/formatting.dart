import 'package:flutter/material.dart';

/// App-wide violet/purple accent palette, matching the wallet logo.
class AppColors {
  static const Color primary = Color(0xFF6C5CE7);
  static const Color primaryDark = Color(0xFF5A4FCF);
  static const Color primaryLight = Color(0xFF8E7CF0);
  static const Color background = Color(0xFFF4F4FB);
  static const Color card = Colors.white;
  static const Color income = Color(0xFF14B789);
  static const Color expense = Color(0xFFEB5757);
}

/// Formats a value as Philippine Pesos, e.g. ₱1,234.50.
String formatPeso(double value) {
  final sign = value < 0 ? '-' : '';
  final abs = value.abs();
  final whole = abs.truncate();
  final fraction = ((abs - whole) * 100).round().toString().padLeft(2, '0');

  // Insert thousands separators.
  final digits = whole.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
    buffer.write(digits[i]);
  }

  return '$sign₱${buffer.toString()}.$fraction';
}

String formatDate(DateTime d) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  return '${months[d.month - 1]} ${d.day}, ${d.year}';
}

const Map<String, IconData> kCategoryIcons = {
  'Food': Icons.restaurant,
  'Transport': Icons.directions_bus,
  'Shopping': Icons.shopping_bag,
  'Bills': Icons.receipt_long,
  'Entertainment': Icons.movie,
  'Health': Icons.favorite,
  'Salary': Icons.work,
  'Allowance': Icons.savings,
  'Gift': Icons.card_giftcard,
  'Business': Icons.business_center,
  'Other': Icons.category,
};

const Map<String, Color> kCategoryColors = {
  'Food': Color(0xFFEB5757),
  'Transport': Color(0xFF2D9CDB),
  'Shopping': Color(0xFF9B51E0),
  'Bills': Color(0xFFF2994A),
  'Entertainment': Color(0xFFEB5BB0),
  'Health': Color(0xFF27AE60),
  'Salary': Color(0xFF14B789),
  'Allowance': Color(0xFF56CCF2),
  'Gift': Color(0xFFBB6BD9),
  'Business': Color(0xFF6C5CE7),
  'Other': Color(0xFF828282),
};

IconData iconForCategory(String category) =>
    kCategoryIcons[category] ?? Icons.category;

Color colorForCategory(String category) =>
    kCategoryColors[category] ?? const Color(0xFF828282);
