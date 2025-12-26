// Add Income Screen
// 
// Form for creating new income transaction
// 
// Form fields needed:
// 1. Title/Description (text input)
// 2. Amount (numeric input, always positive)
// 3. Date (date picker, defaults to today)
// 4. Category (dropdown or selection, income categories only)
// 5. Recurring toggle (optional)
//    - If enabled: Show frequency selector (daily/weekly/monthly/yearly)
//    - Start date (defaults to selected date)
//    - End date (optional, for finite recurring)
//
// Props needed:
// - initialData: Optional (for editing existing income)
//
// Behavior:
// - Validate all required fields
// - Amount must be > 0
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
//
// Future feature:
// - Photo attachment
// - Notes field
