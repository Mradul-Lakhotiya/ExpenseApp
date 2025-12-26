// Selected Month Provider
// 
// State management for Home Page month navigation
// 
// State to manage:
// - DateTime selectedMonth (current month by default)
// - DateTime? firstAvailableMonth (earliest transaction date)
// - DateTime currentRealMonth (always real current month)
//
// Methods needed:
// - selectMonth(DateTime month): Update selected month
// - navigateToPreviousMonth(): Move to previous month
// - navigateToNextMonth(): Move to next month
// - canNavigatePrevious(): Check if can go back
// - canNavigateNext(): Check if can go forward
// - resetToCurrentMonth(): Jump to real current month
//
// Navigation constraints:
// - Cannot go before firstAvailableMonth
// - Cannot go after currentRealMonth
// - Month navigation is calendar-based (not relative days)
//
// Used by:
// - Home Page (all components listen to this)
// - Month Navigation Widget (controls this)
//
// NOT used by:
// - Analytics Page (always uses real current month)
//
// State management:
// - Provider with ChangeNotifier
// - Notifies listeners when month changes
