// Category Model
// 
// This model represents an expense or income category
// 
// Properties needed:
// - id: Unique identifier
// - name: Category name (e.g., "Food", "Transport", "Salary")
// - icon: Icon data or icon code
// - isExpenseCategory: Boolean (true for expense categories, false for income)
//
// Default categories to include:
// Expense categories: Food, Transport, Shopping, Bills, Entertainment, Health, Other
// Income categories: Salary, Freelance, Investment, Gift, Other
//
// Methods needed:
// - toJson(): Convert to JSON for storage
// - fromJson(): Create from JSON
// - getDefaultCategories(): Static method to return default categories
