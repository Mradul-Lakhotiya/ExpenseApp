// Transaction Provider
// 
// State management for transactions
// 
// State management approach options:
// 1. Provider package (simple, recommended)
// 2. Riverpod (modern, type-safe)
// 3. Bloc (complex, overkill for this app)
// 4. GetX (opinionated)
//
// Recommended: Provider with ChangeNotifier
// - Simple and effective
// - Well-documented
// - Sufficient for app complexity
//
// State to manage:
// - List<Transaction> transactions
// - List<RecurringTransaction> recurringTransactions
// - bool isLoading
//
// Methods needed:
// - loadTransactions(): Load from storage
// - addTransaction(Transaction): Add and persist
// - deleteTransaction(String id): Delete and persist
// - deleteMultipleTransactions(List<String> ids): Batch delete
// - addRecurringTransaction(RecurringTransaction): Add recurring source
// - deleteRecurringTransaction(String id): Delete recurring
// - getTransactionsForMonth(DateTime month): Filter by month
// - getMonthlyIncome(DateTime month): Calculate income
// - getMonthlyExpense(DateTime month): Calculate expense
// - getTotalSavings(): Calculate all-time savings
// - generateRecurringTransactions(): Trigger auto-generation
//
// Integration:
// - Uses TransactionService for business logic
// - Uses RecurringTransactionService for recurring logic
// - Notifies listeners on state changes
