import 'package:flutter/material.dart';
import '../../../constants/app_constants.dart';

/// Total Savings Header Widget
/// Primary visual element on Analytics Page
/// Shows total accumulated savings since app start
class TotalSavingsHeader extends StatelessWidget {
  final double totalSavings;

  const TotalSavingsHeader({
    super.key,
    required this.totalSavings,
  });

  @override
  Widget build(BuildContext context) {
    final isPositive = totalSavings >= 0;
    final displayAmount = totalSavings.abs();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Total saved',
            style: TextStyle(
              fontSize: 16,
              color: AppConstants.getSecondaryTextColor(context),
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                isPositive ? '+' : '-',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: isPositive ? const Color(0xFF4CAF50) : const Color(0xFFF44336),
                ),
              ),
              Text(
                '\$${displayAmount.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.getTextColor(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

