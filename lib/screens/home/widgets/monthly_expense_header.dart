import 'package:flutter/material.dart';

/// Monthly Expense Header Widget
/// 
/// Primary visual element on Home Page
/// Shows total expenses for selected month
class MonthlyExpenseHeader extends StatelessWidget {
  final double amount;

  const MonthlyExpenseHeader({super.key, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 8),
      child: Column(
        children: [
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: const TextStyle(
              fontSize: 56,
              fontWeight: FontWeight.bold,
              color: Color(0xFFF44336),
              height: 1.0,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Total Expenses',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}// - Simple, minimal design
