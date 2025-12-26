// Home Screen
// 
// Main home page that shows current month's financial snapshot
// 
// Components to include (top to bottom):
// 1. Monthly Expense Header (large, prominent)
// 2. Monthly Income Display (smaller, below expense header)
// 3. 6-Month Expense Graph (shows last 6 months including current)
// 4. Month Navigation (arrows and month label)
// 5. Transactions List (current month only, newest first)
// 6. Bottom Navigation Bar
// 7. Add FAB (center button)
//
// State management needed:
// - selectedMonth: Track which month is being viewed
// - transactions: List of transactions for selected month
// - monthlyExpense: Total expense for selected month
// - monthlyIncome: Total income for selected month
//
// Behavior:
// - Default to current real month on launch
// - Month navigation updates all components
// - Add FAB opens action menu (income/expense buttons)
// - Read-only transaction list (no editing on this screen)
