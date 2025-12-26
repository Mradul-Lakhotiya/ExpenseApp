// Transaction Service
// 
// Business logic for managing transactions
// 
// Responsibilities:
// - CRUD operations for transactions
// - Calculate monthly totals (income, expense)
// - Calculate total savings (all-time)
// - Filter transactions by date range
// - Filter transactions by category
// - Get transactions for specific month
// - Validate transaction data
//
// Methods needed:
// - addTransaction(Transaction): Add new transaction
// - deleteTransaction(String id): Delete transaction by ID
// - deleteMultipleTransactions(List<String> ids): Batch delete
// - getTransactionById(String id): Get single transaction
// - getAllTransactions(): Get all transactions
// - getTransactionsForMonth(DateTime month): Get month's transactions
// - getMonthlyIncome(DateTime month): Calculate month's income
// - getMonthlyExpense(DateTime month): Calculate month's expense
// - getTotalSavings(): Calculate all-time savings
// - getExpensesByCategory(DateTime month): Category breakdown
// - getLast6MonthsExpenses(DateTime endMonth): For graph
//
// Integration:
// - Uses StorageService for persistence
// - Works with RecurringTransactionService for auto-generated transactions
