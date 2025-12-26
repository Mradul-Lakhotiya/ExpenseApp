// Calculation Utility Functions
// 
// Helper functions for financial calculations
// 
// Functions needed:
// 
// - calculateTotalIncome(List<Transaction> transactions): Sum all income
// - calculateTotalExpense(List<Transaction> transactions): Sum all expenses
// - calculateMonthlySavings(double income, double expense): income - expense
// - calculateTotalSavings(List<double> monthlySavings): Sum all savings
// - formatCurrency(double amount): Format as currency (e.g., "$1,234.56")
// - formatCurrencyCompact(double amount): Format compact (e.g., "$1.2k")
// - parseCurrencyInput(String input): Parse user input to double
// - calculatePercentage(double part, double whole): Get percentage
// - calculateCategoryBreakdown(List<Transaction>, Category): Group by category
// - sortTransactionsByDate(List<Transaction>, bool descending): Sort transactions
// - getTopCategories(Map<Category, double>, int count): Get highest spending
//
// Validation helpers:
// - isValidAmount(String input): Check if valid number
// - isPositiveAmount(double amount): Check if > 0
//
// Aggregation helpers:
// - groupTransactionsByMonth(List<Transaction>): Map<DateTime, List<Transaction>>
// - aggregateMonthlyTotals(Map<DateTime, List<Transaction>>): Monthly sums
//
// Use standard Dart math library
// Consider intl package for currency formatting with locale
