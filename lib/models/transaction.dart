// Transaction Model
// 
// This model represents a single financial transaction (income or expense)
// 
// Properties needed:
// - id: Unique identifier
// - title: Transaction description
// - amount: Transaction amount (positive for income, negative for expense)
// - date: Date of transaction
// - category: Category object or reference
// - isExpense: Boolean flag (true for expense, false for income)
// - isRecurring: Boolean flag to indicate if auto-generated from recurring transaction
// - recurringTransactionId: Reference to parent recurring transaction (if applicable)
//
// Methods needed:
// - toJson(): Convert to JSON for storage
// - fromJson(): Create from JSON
// - copyWith(): Create modified copy
