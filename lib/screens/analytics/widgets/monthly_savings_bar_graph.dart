import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../constants/app_constants.dart';

/// Monthly Savings Bar Graph Widget
/// Shows income (green) with expense (red) overlay per month
class MonthlySavingsBarGraph extends StatelessWidget {
  final List<DateTime> months;
  final List<double> incomes;
  final List<double> expenses;

  const MonthlySavingsBarGraph({
    super.key,
    required this.months,
    required this.incomes,
    required this.expenses,
  });

  @override
  Widget build(BuildContext context) {
    if (months.isEmpty || incomes.isEmpty || expenses.isEmpty) {
      return SizedBox(
        height: 200,
        child: Center(
          child: Text(
            'No data yet',
            style: TextStyle(color: AppConstants.getSecondaryTextColor(context)),
          ),
        ),
      );
    }

    // Find max value for scaling
    final maxValue = incomes.reduce((a, b) => a > b ? a : b);
    if (maxValue <= 0) {
      return SizedBox(
        height: 200,
        child: Center(
          child: Text(
            'No income data',
            style: TextStyle(color: AppConstants.getSecondaryTextColor(context)),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Monthly savings',
            style: TextStyle(
              fontSize: 16,
              color: AppConstants.getSecondaryTextColor(context),
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 210,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(months.length, (index) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: _SavingsBar(
                      month: months[index],
                      income: incomes[index],
                      expense: expenses[index],
                      maxValue: maxValue,
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _SavingsBar extends StatelessWidget {
  final DateTime month;
  final double income;
  final double expense;
  final double maxValue;

  const _SavingsBar({
    required this.month,
    required this.income,
    required this.expense,
    required this.maxValue,
  });

  @override
  Widget build(BuildContext context) {
    final incomeHeight = (income / maxValue) * 180;
    final expenseHeight = (expense / maxValue) * 180;

    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Bar container
        SizedBox(
          height: 180,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Stack(
              alignment: Alignment.bottomCenter,
              clipBehavior: Clip.none,
              children: [
                // Green bar (income)
                Container(
                  height: incomeHeight,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4CAF50),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                // Red bar (expense) - overlay
                Container(
                  height: expenseHeight.clamp(0, incomeHeight),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF44336),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        // Month label
        Builder(
          builder: (context) => Text(
            DateFormat('MMM').format(month),
            style: TextStyle(
              fontSize: 10,
              color: AppConstants.getSecondaryTextColor(context),
            ),
          ),
        ),
      ],
    );
  }
}

