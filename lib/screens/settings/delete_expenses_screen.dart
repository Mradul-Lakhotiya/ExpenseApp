// Delete Expenses Screen
// 
// Dedicated screen for selecting and deleting expense transactions
// 
// Display requirements:
// - List of all expense transactions (one-time + recurring)
// - Each item has selectable circle on the left
// - Show transaction details: title, amount, date, category
// - "Select All" option at top or bottom
// - Fixed bottom action button: "Delete Selected"
//
// Data needed:
// - All expense transactions
// - All recurring expense sources
//
// Behavior:
// - Multi-select support (checkboxes or circles)
// - "Select All" toggles all items
// - "Delete Selected" shows confirmation dialog
// - Confirmation required before deletion
// - Deletion is permanent
// - Returns to Settings after successful deletion
//
// Recurring expense deletion:
// - Deleting recurring expense stops future generation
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
