// Recurring Transaction Service
// 
// Business logic for managing recurring transactions
// 
// Responsibilities:
// - CRUD operations for recurring transactions
// - Auto-generate transaction instances for current month
// - Check if generation needed for any month
// - Prevent duplicate generation
// - Handle recurring transaction deletion
//
// Methods needed:
// - addRecurringTransaction(RecurringTransaction): Add new recurring source
// - deleteRecurringTransaction(String id): Delete recurring source
//   * Stops future generation
//   * Keeps past auto-generated transactions
// - getAllRecurringTransactions(): Get all recurring sources
// - getRecurringById(String id): Get single recurring source
// - generateTransactionsForMonth(DateTime month): Auto-generate for month
//   * Check lastGeneratedDate to avoid duplicates
//   * Create transaction instances
//   * Update lastGeneratedDate
// - generateTransactionsUpToCurrent(): Ensure all past months generated
// - shouldGenerateForMonth(RecurringTransaction, DateTime): Check logic
//
// Auto-generation triggers:
// - App launch: Generate for current month if needed
// - Month navigation: Generate for viewed month if needed
// - Background task: Daily check (future feature)
//
// Integration:
// - Uses StorageService for persistence
// - Creates Transactions via TransactionService
