// Delete Income Screen
// 
// Dedicated screen for selecting and deleting income transactions
// 
// Display requirements:
// - List of all income transactions (one-time + recurring)
// - Each item has selectable circle on the left
// - Show transaction details: title, amount, date, category
// - "Select All" option at top or bottom
// - Fixed bottom action button: "Delete Selected"
//
// Data needed:
// - All income transactions
// - All recurring income sources
//
// Behavior:
// - Multi-select support (checkboxes or circles)
// - "Select All" toggles all items
// - "Delete Selected" shows confirmation dialog
// - Confirmation required before deletion
// - Deletion is permanent
// - Returns to Settings after successful deletion
//
// Recurring income deletion:
// - Deleting recurring income stops future generation
// - Keeps all past auto-generated entries
//
// Safety:
// - Confirmation dialog with clear message
// - Show count of items to be deleted
// - Cancel option always available
//
// Styling:
// - Checkbox list
// - Clear visual selection state
// - Fixed bottom button for safety
