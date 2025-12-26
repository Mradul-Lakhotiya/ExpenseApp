// Storage Service
// 
// Local data persistence layer
// 
// Responsibilities:
// - Save and load transactions
// - Save and load recurring transactions
// - Save and load user preferences (theme, username)
// - Initialize default categories
// - Provide data persistence abstraction
//
// Implementation options:
// 1. shared_preferences (simple key-value, good for small data)
// 2. sqflite (SQL database, good for complex queries)
// 3. hive (fast NoSQL, good balance)
// 4. isar (modern, fast, recommended)
//
// Recommended: Start with shared_preferences + JSON
// - Simple to implement
// - Sufficient for v1
// - Can migrate to database later if needed
//
// Methods needed:
// - saveTransactions(List<Transaction>): Persist all transactions
// - loadTransactions(): Load all transactions
// - saveRecurringTransactions(List<RecurringTransaction>): Persist recurring
// - loadRecurringTransactions(): Load recurring
// - saveUserPreferences(Map<String, dynamic>): Save settings
// - loadUserPreferences(): Load settings
// - clearAllData(): Factory reset
//
// Data format:
// - JSON serialization
// - Single key for transactions list
// - Single key for recurring list
// - Separate keys for preferences
