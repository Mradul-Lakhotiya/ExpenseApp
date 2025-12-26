// Total Savings Header Widget
// 
// Primary visual element on Analytics Page
// 
// Display requirements:
// - Show total accumulated savings since app start
// - Savings formula:
//   * monthlySavings = monthlyIncome - monthlyExpenses
//   * totalSavings = sum(monthlySavings for all months)
// - Include all months from first transaction to current month
// - Large text with label: "Total saved" or similar
// - Simple display, no cards or decorative elements
// - Black and white styling
//
// Props needed:
// - totalSavings: double
//
// Behavior:
// - Recalculates when transactions are added/deleted
// - Can be positive (saved) or negative (debt/overspent)
//
// Styling:
// - Largest element on Analytics Page
// - Clear, prominent number
// - Minimal design
