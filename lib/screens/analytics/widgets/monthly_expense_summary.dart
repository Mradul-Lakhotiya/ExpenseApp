// Monthly Expense Summary Widget
// 
// Category-wise breakdown of current month expenses
// 
// Display requirements:
// - Show expenses by category for REAL CURRENT MONTH only
// - Sort by highest expense (descending)
// - Highlight top spending category/categories
// - Text-based or minimal horizontal bars
// - NO pie charts
// - Black and white with optional red accent for emphasis
//
// Data needed:
// - Category names
// - Expense amounts per category
// - Percentage of total (optional)
//
// Props needed:
// - categoryExpenses: Map<Category, double>
// - totalExpense: double
//
// Behavior:
// - Updates in real-time as transactions are added
// - Shows only categories with expenses > 0
// - Answers: "Where is my money going RIGHT NOW?"
//
// Styling:
// - Simple list or bar layout
// - Minimal spacing
// - Focus on numbers and category names
//
// Timeframe justification:
// - Current month focus answers "What am I doing now?"
// - Historical category analysis can be added later if needed
