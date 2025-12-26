// Recurring Transaction Model
// 
// This model represents a recurring income or expense pattern
// 
// Properties needed:
// - id: Unique identifier
// - title: Transaction description
// - amount: Transaction amount
// - category: Category object or reference
// - isExpense: Boolean flag
// - frequency: Enum (daily, weekly, monthly, yearly)
// - startDate: When recurring transaction begins
// - endDate: Optional end date (null for indefinite)
// - lastGeneratedDate: Track last auto-generation to avoid duplicates
//
// Methods needed:
// - toJson(): Convert to JSON for storage
// - fromJson(): Create from JSON
// - shouldGenerateForMonth(): Check if transaction should generate for given month
// - generateTransactionsForMonth(): Create transaction instances for a month
