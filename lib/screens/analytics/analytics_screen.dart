// Analytics Screen
// 
// Provides financial insights and analysis
// 
// IMPORTANT: Analytics ALWAYS shows REAL CURRENT MONTH data
// - Ignores Home's selectedMonth
// - Always displays current calendar month data
// - This is intentional design to avoid misleading historical analysis
//
// Components to include (top to bottom):
// 1. Total Savings Header (all-time savings)
// 2. Monthly Savings Bar Graph (multi-month historical)
// 3. Monthly Expense Summary (current month only, category breakdown)
// 4. Bottom Navigation Bar
// 5. Add FAB (functional, opens action menu)
//
// Questions this page answers:
// - How much have I saved over time?
// - How do income and expenses compare month by month?
// - Where is my money mostly going this month?
//
// State management needed:
// - allMonthsData: Historical data for bar graph
// - totalSavings: Accumulated savings since app start
// - currentMonthCategories: Category breakdown for real current month
//
// Constraints:
// - No transaction editing on this page
// - No recent transaction list
// - No timeframe switching
// - Read-only display (but Add FAB is active)
