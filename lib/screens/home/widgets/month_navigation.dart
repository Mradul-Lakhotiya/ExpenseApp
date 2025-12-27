import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:expense_app/constants/app_constants.dart';

/// Month Navigation Widget
/// 
/// Allows user to navigate between months
/// Updates all Home Page data when month changes
class MonthNavigation extends StatelessWidget {
  final DateTime selectedMonth;
  final Function(int) onMonthChanged;

  const MonthNavigation({
    super.key,
    required this.selectedMonth,
    required this.onMonthChanged,
  });

  @override
  Widget build(BuildContext context) {
    final iconColor = AppConstants.getTextColor(context).withValues(alpha: 0.5);
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: () => onMonthChanged(-1),
            color: iconColor,
            iconSize: 28,
          ),
          const SizedBox(width: 24),
          Text(
            DateFormat('MMM yyyy').format(selectedMonth),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppConstants.getTextColor(context),
            ),
          ),
          const SizedBox(width: 24),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: () => onMonthChanged(1),
            color: iconColor,
            iconSize: 28,
          ),
        ],
      ),
    );
  }
}
