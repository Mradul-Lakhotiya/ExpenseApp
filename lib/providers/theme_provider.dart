// Theme Provider
// 
// State management for app theme (Light/Dark mode)
// 
// State to manage:
// - ThemeMode selectedTheme (light, dark, or system)
// - Persisted preference
//
// Methods needed:
// - loadThemePreference(): Load from storage
// - setTheme(ThemeMode mode): Update and persist theme
// - toggleTheme(): Switch between light and dark
//
// Theme definitions:
// - Light mode: White background, black text
// - Dark mode: Black background, white text
// - Consistent colors:
//   * Green for income (both modes)
//   * Red for expense (both modes)
//   * Minimal other colors
//
// Integration:
// - Used by MaterialApp themeMode
// - Controlled by Appearance Section in Settings
// - Persisted via StorageService
//
// State management:
// - Provider with ChangeNotifier
// - Notifies listeners when theme changes
// - App rebuilds with new theme
