// Date Utility Functions
// 
// Helper functions for date manipulation and formatting
// 
// Functions needed:
// 
// - getMonthStart(DateTime date): Get first day of month
// - getMonthEnd(DateTime date): Get last day of month
// - isSameMonth(DateTime a, DateTime b): Compare months
// - formatMonthYear(DateTime date): Format as "Sep 2024"
// - formatShortDate(DateTime date): Format as "Dec 26"
// - formatFullDate(DateTime date): Format as "December 26, 2025"
// - getCurrentMonth(): Get current calendar month
// - getMonthsRange(DateTime start, DateTime end): Get list of months
// - getPreviousMonth(DateTime date): Get previous calendar month
// - getNextMonth(DateTime date): Get next calendar month
// - getLast6Months(DateTime endMonth): Get array of last 6 months
// - isCurrentMonth(DateTime date): Check if date is in current month
// - daysBetween(DateTime a, DateTime b): Calculate difference
// - isAfter(DateTime a, DateTime b): Date comparison
// - isBefore(DateTime a, DateTime b): Date comparison
//
// Month navigation helpers:
// - canNavigateToPreviousMonth(DateTime current, DateTime? firstDate)
// - canNavigateToNextMonth(DateTime current, DateTime realCurrent)
//
// Recurring transaction helpers:
// - getNextOccurrence(DateTime start, Frequency freq): Calculate next date
// - shouldGenerateForMonth(DateTime start, DateTime? end, DateTime targetMonth)
// - getDatesInMonth(DateTime start, Frequency freq, DateTime month): For recurring
//
// Use intl package for localization-ready formatting
