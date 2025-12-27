import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:expense_app/screens/settings/widgets/user_info_section.dart';
import 'package:expense_app/screens/settings/widgets/data_management_section.dart';
import 'package:expense_app/screens/settings/widgets/appearance_section.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  ThemeMode _currentTheme = ThemeMode.light;
  String _userName = 'User';

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // Load theme preference
      final themeModeString = prefs.getString('theme_mode');
      if (themeModeString != null) {
        _currentTheme = ThemeMode.values.firstWhere(
          (e) => e.toString() == themeModeString,
          orElse: () => ThemeMode.light,
        );
      }
      // Load username
      _userName = prefs.getString('user_name') ?? 'User';
    });
  }

  void _handleThemeChanged(ThemeMode newTheme) {
    setState(() {
      _currentTheme = newTheme;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: const Text(
                'Settings',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            
            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // 1. User Information Section
                    UserInfoSection(userName: _userName),
                    const Divider(),
                    
                    // 2. Data Management Section
                    const SizedBox(height: 16),
                    const DataManagementSection(),
                    const Divider(),
                    
                    // 3. Appearance Section
                    const SizedBox(height: 16),
                    AppearanceSection(
                      currentTheme: _currentTheme,
                      onThemeChanged: _handleThemeChanged,
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
