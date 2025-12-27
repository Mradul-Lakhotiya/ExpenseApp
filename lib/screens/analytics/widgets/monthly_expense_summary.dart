import 'package:flutter/material.dart';
import '../../../constants/app_constants.dart';

/// Monthly Expense Summary Widget
/// Category-wise breakdown of current month expenses
class MonthlyExpenseSummary extends StatelessWidget {
  final Map<String, double> categoryExpenses;
  final double totalExpense;

  const MonthlyExpenseSummary({
    super.key,
    required this.categoryExpenses,
    required this.totalExpense,
  });

  @override
  Widget build(BuildContext context) {
    if (categoryExpenses.isEmpty || totalExpense <= 0) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          'No expenses this month',
          style: TextStyle(color: AppConstants.getSecondaryTextColor(context)),
        ),
      );
    }

    // Sort by highest expense
    final sortedEntries = categoryExpenses.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Where your money went',
            style: TextStyle(
              fontSize: 16,
              color: AppConstants.getSecondaryTextColor(context),
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 16),
          ...sortedEntries.map((entry) {
            final percentage = (entry.value / totalExpense * 100);
            final isTopCategory = entry.value == sortedEntries.first.value;

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          entry.key,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: isTopCategory ? FontWeight.w600 : FontWeight.w400,
                            color: AppConstants.getTextColor(context),
                          ),
                        ),
                      ),
                      Text(
                        '\$${entry.value.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: isTopCategory ? FontWeight.w600 : FontWeight.w400,
                          color: const Color(0xFFF44336),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Horizontal bar
                  Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.grey[800]
                          : Colors.grey[200],
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: percentage / 100,
                      child: Container(
                        decoration: BoxDecoration(
                          color: isTopCategory 
                              ? const Color(0xFFF44336)
                              : (Theme.of(context).brightness == Brightness.dark
                                  ? Colors.grey[600]
                                  : Colors.grey[400]),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

