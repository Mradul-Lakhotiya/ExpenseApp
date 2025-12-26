// Monthly Savings Bar Graph Widget
// 
// Complex visualization showing income, expense, and savings per month
// 
// Display requirements:
// - One bar per calendar month
// - Bar composition:
//   * Total bar height = total income (green)
//   * Red overlay segment = total expenses
//   * Visible green portion = savings (income - expenses)
//
// Visual interpretation:
// - Green visible above red = positive savings
// - Red equals green = zero savings (broke even)
// - Red extends beyond green = negative savings (overspent)
//
// Color usage (CRITICAL - semantic meaning):
// - GREEN = income
// - RED = expense
// - Green minus red = savings
//
// Data needed:
// - Monthly income totals (array)
// - Monthly expense totals (array)
// - Month labels
//
// Constraints:
// - No daily data (monthly only)
// - Minimal axis labels
// - No legend needed (colors are self-explanatory)
//
// This is the CORE insight visualization of the app
// Complexity is justified here - answers "How much did I save and why?"
//
// Library suggestions:
// - fl_chart with custom bar rendering
// - Or custom Canvas painting for precise overlay control
