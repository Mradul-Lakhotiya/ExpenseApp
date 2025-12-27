import '../models/transaction.dart';

/// Transaction Service
/// Manages all transaction data (in-memory for now)
class TransactionService {
  static final TransactionService _instance = TransactionService._internal();
  factory TransactionService() => _instance;
  TransactionService._internal();

  final List<Transaction> _transactions = [];
  int _idCounter = 0;

  /// Add a new transaction
  void addTransaction(Transaction transaction) {
    _transactions.add(transaction);
  }

  /// Create and add a transaction
  String createTransaction({
    required String title,
    required double amount,
    required DateTime date,
    required bool isExpense,
  }) {
    final id = 'txn_${_idCounter++}';
    final transaction = Transaction(
      id: id,
      title: title,
      amount: isExpense ? -amount.abs() : amount.abs(),
      date: date,
      isExpense: isExpense,
    );
    addTransaction(transaction);
    return id;
  }

  /// Get all transactions
  List<Transaction> getAllTransactions() {
    return List.unmodifiable(_transactions);
  }

  /// Delete a transaction by ID
  bool deleteTransaction(String id) {
    final index = _transactions.indexWhere((txn) => txn.id == id);
    if (index != -1) {
      _transactions.removeAt(index);
      return true;
    }
    return false;
  }

  /// Delete multiple transactions by IDs
  int deleteMultipleTransactions(List<String> ids) {
    int deletedCount = 0;
    for (final id in ids) {
      if (deleteTransaction(id)) {
        deletedCount++;
      }
    }
    return deletedCount;
  }

  /// Get transactions for a specific month
  List<Transaction> getTransactionsForMonth(DateTime month) {
    return _transactions.where((txn) {
      return txn.date.year == month.year && txn.date.month == month.month;
    }).toList()
      ..sort((a, b) => b.date.compareTo(a.date)); // Newest first
  }

  /// Get total expenses for a specific month
  double getMonthlyExpenses(DateTime month) {
    return _transactions
        .where((txn) =>
            txn.isExpense &&
            txn.date.year == month.year &&
            txn.date.month == month.month)
        .fold(0.0, (sum, txn) => sum + txn.amount.abs());
  }

  /// Get total income for a specific month
  double getMonthlyIncome(DateTime month) {
    return _transactions
        .where((txn) =>
            !txn.isExpense &&
            txn.date.year == month.year &&
            txn.date.month == month.month)
        .fold(0.0, (sum, txn) => sum + txn.amount);
  }

  /// Get expenses for last N months
  List<double> getExpensesForMonths(List<DateTime> months) {
    return months.map((month) => getMonthlyExpenses(month)).toList();
  }

  /// Get total savings (all-time)
  double getTotalSavings() {
    if (_transactions.isEmpty) return 0.0;
    
    // Get all unique months with transactions
    final monthsSet = <String>{};
    for (var txn in _transactions) {
      monthsSet.add('${txn.date.year}-${txn.date.month}');
    }
    
    // Calculate savings for each month
    double totalSavings = 0.0;
    for (var monthKey in monthsSet) {
      final parts = monthKey.split('-');
      final year = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final date = DateTime(year, month);
      
      final income = getMonthlyIncome(date);
      final expenses = getMonthlyExpenses(date);
      totalSavings += (income - expenses);
    }
    
    return totalSavings;
  }

  /// Get list of all months with transactions (sorted oldest to newest)
  List<DateTime> getMonthsWithTransactions() {
    if (_transactions.isEmpty) return [];
    
    final monthsSet = <String>{};
    for (var txn in _transactions) {
      monthsSet.add('${txn.date.year}-${txn.date.month.toString().padLeft(2, '0')}');
    }
    
    final months = monthsSet.map((monthKey) {
      final parts = monthKey.split('-');
      return DateTime(int.parse(parts[0]), int.parse(parts[1]));
    }).toList()
      ..sort((a, b) => a.compareTo(b));
    
    return months;
  }

  /// Get income and expense data for multiple months
  Map<String, List<double>> getMonthlyData(List<DateTime> months) {
    final incomes = months.map((m) => getMonthlyIncome(m)).toList();
    final expenses = months.map((m) => getMonthlyExpenses(m)).toList();
    
    return {
      'income': incomes,
      'expenses': expenses,
    };
  }

  /// Get category-wise expenses for current month
  /// Note: Since we don't have categories yet, group by title
  Map<String, double> getCategoryExpenses(DateTime month) {
    final categoryMap = <String, double>{};
    
    final monthTransactions = _transactions.where((txn) =>
        txn.isExpense &&
        txn.date.year == month.year &&
        txn.date.month == month.month);
    
    for (var txn in monthTransactions) {
      final category = txn.title; // Using title as category for now
      categoryMap[category] = (categoryMap[category] ?? 0.0) + txn.amount.abs();
    }
    
    return categoryMap;
  }

  /// Clear all transactions (for testing)
  void clearAll() {
    _transactions.clear();
    _idCounter = 0;
  }
}

