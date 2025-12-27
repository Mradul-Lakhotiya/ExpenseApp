import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:expense_app/main.dart';
import 'package:expense_app/constants/app_constants.dart';

/// Appearance Section
/// Section for controlling visual theme preferences
/// Provides Light/Dark mode selection with persistence
class AppearanceSection extends StatefulWidget {
  final ThemeMode currentTheme;
  final Function(ThemeMode) onThemeChanged;

  const AppearanceSection({
    super.key,
    required this.currentTheme,
    required this.onThemeChanged,
  });

  @override
  State<AppearanceSection> createState() => _AppearanceSectionState();
}

class _AppearanceSectionState extends State<AppearanceSection> {
  late ThemeMode _selectedTheme;

  @override
  void initState() {
    super.initState();
    _selectedTheme = widget.currentTheme;
  }

  Future<void> _updateTheme(ThemeMode theme) async {
    setState(() {
      _selectedTheme = theme;
    });
    widget.onThemeChanged(theme);
    
    // Persist theme preference
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme_mode', theme.toString());
    
    // Update app-wide theme
    if (mounted) {
      ExpenseTrackerApp.updateTheme(context, theme);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section label
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            'Appearance',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppConstants.getSecondaryTextColor(context),
            ),
          ),
        ),
        // Light Mode option
        ListTile(
          leading: Radio<ThemeMode>(
            value: ThemeMode.light,
            groupValue: _selectedTheme,
            onChanged: (ThemeMode? value) {
              if (value != null) {
                _updateTheme(value);
              }
            },
          ),
          title: const Text('Light Mode'),
          onTap: () => _updateTheme(ThemeMode.light),
        ),
        // Dark Mode option
        ListTile(
          leading: Radio<ThemeMode>(
            value: ThemeMode.dark,
            groupValue: _selectedTheme,
            onChanged: (ThemeMode? value) {
              if (value != null) {
                _updateTheme(value);
              }
            },
          ),
          title: const Text('Dark Mode'),
          onTap: () => _updateTheme(ThemeMode.dark),
        ),
      ],
    );
  }
}
