// Bottom Navigation Bar Widget
// 
// Persistent navigation across main screens
// 
// Display requirements:
// - Three navigation items:
//   1. Home (left)
//   2. Analytics (right)
//   3. Settings (far right)
// - Center position reserved for Add FAB (not a navigation item)
// - Active screen icon highlighted
// - Minimal icons, no labels (or very small labels)
//
// Props needed:
// - currentIndex: int (0=Home, 1=Analytics, 2=Settings)
// - onTabSelected: Callback function
//
// Behavior:
// - Tap on icon navigates to respective screen
// - Visual feedback for active screen
// - Center space remains empty (for FAB overlay)
//
// Styling:
// - Black and white theme
// - Simple icon design
// - Sufficient spacing between items
// - Fixed at bottom of screen
//
// Note: Add button is NOT part of bottom navigation
// It's a separate FAB positioned above navigation bar
