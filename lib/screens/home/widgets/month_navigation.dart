// Month Navigation Widget
// 
// Allow navigation between months (one at a time)
// 
// Display requirements:
// - Positioned below 6-Month Graph, above Transactions List
// - Centered month label in short format (e.g., "Sep 2024")
// - Left arrow (←) to move to previous month
// - Right arrow (→) to move to next month
// - Small and subtle, not visually competing with headers
//
// Behavior:
// - Left arrow: Move to previous calendar month
// - Right arrow: Move to next calendar month
// - Cannot navigate beyond:
//   * First month of recorded data (past limit)
//   * Current real-world month (future limit)
// - Updates all Home Page components when month changes
//
// State management:
// - Updates selectedMonth in parent/provider
// - All Home components listen to selectedMonth changes
//
// Constraints:
// - No date picker
// - No custom date range
// - Month-by-month only
// - No swipe gestures
// - No animation-heavy transitions
