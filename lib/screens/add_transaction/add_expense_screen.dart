// Add Expense Screen
// 
// Form for creating new expense transaction
// 
// Form fields needed:
// 1. Title/Description (text input)
// 2. Amount (numeric input, always positive, stored as negative internally)
// 3. Date (date picker, defaults to today)
// 4. Category (dropdown or selection, expense categories only)
// 5. Recurring toggle (optional)
//    - If enabled: Show frequency selector (daily/weekly/monthly/yearly)
//    - Start date (defaults to selected date)
//    - End date (optional, for finite recurring)
//
// Props needed:
// - initialData: Optional (for editing existing expense)
//
// Behavior:
// - Validate all required fields
// - Amount must be > 0 (stored as negative for expenses)
// - Save creates Transaction or RecurringTransaction
// - If recurring: Creates recurring source (auto-generates instances)
// - If one-time: Creates single transaction
// - Returns to previous screen after save
// - Cancel button discards changes
//
// Styling:
// - Clean form layout
// - Clear labels
// - Validation error messages
// - Save button at bottom
// - Could use subtle red accent for expense context
//
// Future feature:
// - Photo attachment
// - Notes field
