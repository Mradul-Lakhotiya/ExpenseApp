import 'package:flutter/material.dart';
import 'package:expense_app/constants/app_constants.dart';

/// Monthly Income Display Widget
/// 
/// Secondary display element below expense header
/// Shows total income for selected month
class MonthlyIncomeDisplay extends StatelessWidget {
  final double amount;

  const MonthlyIncomeDisplay({super.key, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: RichText(
        text: TextSpan(
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppConstants.getTextColor(context),
          ),
          children: [
            TextSpan(
              text: 'Income: ',
              style: TextStyle(color: AppConstants.getTextColor(context)),
            ),
            TextSpan(
              text: '\$${amount.toStringAsFixed(2)}',
              style: const TextStyle(color: Color(0xFF4CAF50)),
            ),
          ],
        ),
      ),
    );
  }
}
