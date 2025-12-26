// Data Management Section Widget
// 
// Section for managing and deleting financial data
// 
// Display requirements:
// - Section label: "Data Management" or similar
// - Two navigation buttons/items:
//   1. "Delete Expenses" → navigates to delete expenses screen
//   2. "Delete Income" → navigates to delete income screen
//
// Props needed:
// - onDeleteExpensesPressed: Navigation callback
// - onDeleteIncomePressed: Navigation callback
//
// Behavior:
// - Each button navigates to separate dedicated screen
// - No inline deletion on Settings page itself
// - Navigation only, actual deletion happens on detail screens
//
// Data consistency rule:
// - All deletions immediately affect:
//   * Home Page calculations and lists
//   * Analytics Page graphs and summaries
//   * All historical data views
//
// Recurring transaction deletion behavior:
// - Stops future auto-generation
// - Keeps all past auto-generated entries
// - Past savings calculations remain unchanged
//
// Styling:
// - Simple list items or buttons
// - Clear labels
// - Sufficient tap target size
