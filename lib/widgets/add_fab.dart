// Add FAB (Floating Action Button)
// 
// Center button that opens action menu for adding transactions
// 
// Display requirements:
// - Circular button at bottom center
// - Shows plus icon (+) by default
// - Positioned above bottom navigation bar
// - Larger than standard FAB (prominent)
//
// Props needed:
// - isOpen: bool (tracks menu state)
// - onPressed: Callback function
//
// Behavior:
// - Tap once: Opens action menu
//   * Plus icon (+) rotates to cross/X (×)
//   * Background dims
//   * Two diagonal action buttons appear
// - Tap again (cross): Closes menu
//   * Cross rotates back to plus
//   * Background un-dims
//   * Action buttons disappear
// - Tap outside menu: Also closes menu
//
// Animation:
// - Smooth rotation of icon (+ to ×)
// - Fade in/out for background dim
// - Slide or fade for action buttons
//
// Styling:
// - Black or white background (depends on theme)
// - Prominent size
// - Visible on all main screens (Home, Analytics, Settings)
