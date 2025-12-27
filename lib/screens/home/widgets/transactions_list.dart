import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:expense_app/constants/app_constants.dart';

/// Transactions List Widget
/// 
/// Displays transactions for selected month
/// Read-only list, sorted by date (newest first)
class TransactionsList extends StatelessWidget {
  final List<Map<String, dynamic>> transactions;

  const TransactionsList({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    if (transactions.isEmpty) {
      return Center(
        child: Text(
          'No transactions this month',
          style: TextStyle(color: AppConstants.getSecondaryTextColor(context)),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      itemCount: transactions.length,
      itemBuilder: (context, index) {
        final transaction = transactions[index];
        final isExpense = transaction['isExpense'] as bool;
        final amount = transaction['amount'] as double;
        final isDark = Theme.of(context).brightness == Brightness.dark;

        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            children: [
              // Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark ? Colors.grey[800] : Colors.grey[100],
                ),
                child: Icon(
                  isExpense ? Icons.arrow_downward : Icons.arrow_upward,
                  size: 22,
                  color: isDark ? Colors.grey[400] : Colors.black54,
                ),
              ),
              const SizedBox(width: 16),
              // Title and Date
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      transaction['title'] as String,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppConstants.getTextColor(context),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      DateFormat('MMM d').format(transaction['date'] as DateTime),
                      style: TextStyle(
                        fontSize: 13,
                        color: AppConstants.getSecondaryTextColor(context),
                      ),
                    ),
                  ],
                ),
              ),
              // Amount
              Text(
                '${amount >= 0 ? '+' : '-'}\$${amount.abs().toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: amount >= 0 ? const Color(0xFF4CAF50) : const Color(0xFFF44336),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
