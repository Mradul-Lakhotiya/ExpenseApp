import 'package:flutter/material.dart';
import 'widgets/total_savings_header.dart';
import 'widgets/monthly_savings_bar_graph.dart';
import 'widgets/monthly_expense_summary.dart';
import '../../services/transaction_service.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> with AutomaticKeepAliveClientMixin {
  final _transactionService = TransactionService();

  @override
  bool get wantKeepAlive => true;

  @override
  void didUpdateWidget(AnalyticsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Force refresh when widget updates
    setState(() {});
  }

  double _getTotalSavings() {
    return _transactionService.getTotalSavings();
  }

  List<DateTime> _getMonths() {
    final months = _transactionService.getMonthsWithTransactions();
    if (months.isEmpty) {
      // Show current month if no data
      final now = DateTime.now();
      return [DateTime(now.year, now.month)];
    }
    // Show last 6 months or all months if less than 6
    return months.length <= 6 ? months : months.sublist(months.length - 6);
  }

  Map<String, double> _getCategoryExpenses() {
    final now = DateTime.now();
    final currentMonth = DateTime(now.year, now.month);
    return _transactionService.getCategoryExpenses(currentMonth);
  }

  double _getCurrentMonthExpenses() {
    final now = DateTime.now();
    final currentMonth = DateTime(now.year, now.month);
    return _transactionService.getMonthlyExpenses(currentMonth);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // Required for AutomaticKeepAliveClientMixin
    
    final months = _getMonths();
    final data = _transactionService.getMonthlyData(months);
    final totalSavings = _getTotalSavings();
    final categoryExpenses = _getCategoryExpenses();
    final totalExpenses = _getCurrentMonthExpenses();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Total Savings Header
              TotalSavingsHeader(totalSavings: totalSavings),

              // Monthly Savings Bar Graph
              MonthlySavingsBarGraph(
                months: months,
                incomes: data['income']!,
                expenses: data['expenses']!,
              ),

              // Monthly Expense Summary (Current Month)
              MonthlyExpenseSummary(
                categoryExpenses: categoryExpenses,
                totalExpense: totalExpenses,
              ),

              const SizedBox(height: 100), // Space for bottom nav + FAB
            ],
          ),
        ),
      ),
    );
  }
}
