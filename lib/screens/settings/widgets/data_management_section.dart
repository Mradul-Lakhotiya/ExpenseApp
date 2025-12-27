import 'package:flutter/material.dart';
import 'package:expense_app/screens/settings/delete_expenses_screen.dart';
import 'package:expense_app/screens/settings/delete_income_screen.dart';
import 'package:expense_app/constants/app_constants.dart';

/// Data Management Section
/// Section for managing and deleting financial data
/// Provides navigation to deletion screens
class DataManagementSection extends StatelessWidget {
  const DataManagementSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section label
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            'Data Management',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppConstants.getSecondaryTextColor(context),
            ),
          ),
        ),
        // Delete Expenses button
        ListTile(
          leading: const Icon(Icons.money_off, color: Colors.red),
          title: const Text('Delete Expenses'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DeleteExpensesScreen(),
              ),
            );
          },
        ),
        // Delete Income button
        ListTile(
          leading: const Icon(Icons.attach_money, color: Colors.green),
          title: const Text('Delete Income'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DeleteIncomeScreen(),
              ),
            );
          },
        ),
      ],
    );
  }
}
