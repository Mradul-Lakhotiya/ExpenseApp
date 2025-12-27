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

  /// Clear all transactions (for testing)
  void clearAll() {
    _transactions.clear();
    _idCounter = 0;
  }
}

