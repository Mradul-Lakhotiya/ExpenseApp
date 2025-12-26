// Add Action Menu Widget
// 
// Contextual menu that appears when Add FAB is tapped
// 
// Display requirements:
// - Two diagonal action buttons from center:
//   1. Add Income (green button, top-left diagonal)
//   2. Add Expense (red button, top-right diagonal)
// - Dimmed/darkened background overlay
// - Appears above all content
// - Center cross (×) button to close
//
// Props needed:
// - isVisible: bool
// - onAddIncome: Callback to open income form
// - onAddExpense: Callback to open expense form
// - onClose: Callback to close menu
//
// Behavior:
// - Tap "Add Income": Navigate to income form, close menu
// - Tap "Add Expense": Navigate to expense form, close menu
// - Tap background: Close menu
// - Tap center (×): Close menu
//
// Animation:
// - Slide in diagonally from center
// - Fade in background dim
// - Smooth appearance/disappearance
//
// Styling:
// - Green button for income (semantic color)
// - Red button for expense (semantic color)
// - Labels: "Income" and "Expense" or icons
// - Background overlay: semi-transparent black
//
// This is the ONLY place green/red are used outside Analytics
// Color usage is semantic (income vs expense action)
