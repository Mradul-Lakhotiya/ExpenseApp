import 'package:flutter/material.dart';
import 'widgets/monthly_expense_header.dart';
import 'widgets/monthly_income_display.dart';
import 'widgets/six_month_graph.dart';
import 'widgets/transactions_list.dart';
import '../../services/transaction_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with AutomaticKeepAliveClientMixin {
  late DateTime _selectedMonth;
  final _transactionService = TransactionService();

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    // Default to current month
    final now = DateTime.now();
    _selectedMonth = DateTime(now.year, now.month);
  }

  @override
  void didUpdateWidget(HomeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Force refresh when widget updates
    setState(() {});
  }

  // Refresh data after adding transactions
  void _refreshData() {
    setState(() {
      // Triggers rebuild with latest data
    });
  }

  // Single source of truth for month selection
  void _selectMonth(DateTime month) {
    setState(() {
      _selectedMonth = month;
    });
  }

  void _changeMonth(int delta) {
    final newMonth = DateTime(_selectedMonth.year, _selectedMonth.month + delta);
    _selectMonth(newMonth);
  }

  void _onGraphMonthSelected(int index) {
    final months = _getSixMonths();
    if (index >= 0 && index < months.length) {
      _selectMonth(months[index]);
    }
  }

  int _getSelectedGraphIndex() {
    final months = _getSixMonths();
    for (int i = 0; i < months.length; i++) {
      if (months[i].year == _selectedMonth.year && 
          months[i].month == _selectedMonth.month) {
        return i;
      }
    }
    return months.length - 1; // Default to current month
  }

  // Get data from transaction service
  double _getMonthlyExpenses() {
    return _transactionService.getMonthlyExpenses(_selectedMonth);
  }

  double _getMonthlyIncome() {
    return _transactionService.getMonthlyIncome(_selectedMonth);
  }

  List<Map<String, dynamic>> _getTransactions() {
    final transactions = _transactionService.getTransactionsForMonth(_selectedMonth);
    return transactions.map((txn) => {
      'title': txn.title,
      'amount': txn.amount,
      'date': txn.date,
      'isExpense': txn.isExpense,
    }).toList();
  }
  
  List<double> _getSixMonthExpenses() {
    final months = _getSixMonths();
    return _transactionService.getExpensesForMonths(months);
  }
  
  List<DateTime> _getSixMonths() {
    final now = DateTime.now();
    return List.generate(6, (i) => DateTime(now.year, now.month - (5 - i)));
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // Required for AutomaticKeepAliveClientMixin
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Monthly Expense Header
            MonthlyExpenseHeader(amount: _getMonthlyExpenses()),

            // Monthly Income Display
            MonthlyIncomeDisplay(amount: _getMonthlyIncome()),

            // 6-Month Expense Line Graph
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SixMonthGraph(
                expenses: _getSixMonthExpenses(),
                months: _getSixMonths(),
                selectedMonthIndex: _getSelectedGraphIndex(),
                onMonthSelected: _onGraphMonthSelected,
              ),
            ),

            const SizedBox(height: 24),

            // Transactions List
            Expanded(
              child: TransactionsList(
                transactions: _getTransactions(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
