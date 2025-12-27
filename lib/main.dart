import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:expense_app/widgets/bottom_navigation.dart';
import 'package:expense_app/widgets/add_fab.dart';
import 'package:expense_app/widgets/add_action_menu.dart';
import 'package:expense_app/screens/home/home_screen.dart';
import 'package:expense_app/screens/analytics/analytics_screen.dart';
import 'package:expense_app/screens/settings/settings_screen.dart';
import 'package:expense_app/screens/add_income_screen.dart';
import 'package:expense_app/screens/add_expense_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ExpenseTrackerApp());
}

class ExpenseTrackerApp extends StatefulWidget {
  const ExpenseTrackerApp({super.key});

  @override
  State<ExpenseTrackerApp> createState() => _ExpenseTrackerAppState();

  // Static method to update theme from anywhere in the widget tree
  static void updateTheme(BuildContext context, ThemeMode newTheme) {
    context.findAncestorStateOfType<_ExpenseTrackerAppState>()?.updateTheme(newTheme);
  }
}

class _ExpenseTrackerAppState extends State<ExpenseTrackerApp> {
  ThemeMode _themeMode = ThemeMode.light;

  @override
  void initState() {
    super.initState();
    _loadThemePreference();
  }

  Future<void> _loadThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    final themeModeString = prefs.getString('theme_mode');
    if (themeModeString != null) {
      setState(() {
        _themeMode = ThemeMode.values.firstWhere(
          (e) => e.toString() == themeModeString,
          orElse: () => ThemeMode.light,
        );
      });
    }
  }

  void updateTheme(ThemeMode newTheme) {
    setState(() {
      _themeMode = newTheme;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.black,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.white,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: Colors.black,
        useMaterial3: true,
      ),
      themeMode: _themeMode,
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  bool _isAddMenuOpen = false;
  int _refreshKey = 0; // Key to force screen rebuilds
  
  static const double bottomBarHeight = 65;

  List<Widget> _buildScreens() {
    return [
      HomeScreen(key: ValueKey('home_$_refreshKey')),
      AnalyticsScreen(key: ValueKey('analytics_$_refreshKey')),
      const SettingsScreen(),
    ];
  }

  void _onNavigationSelected(int index) {
    setState(() {
      _currentIndex = index;
      _isAddMenuOpen = false; // Close menu when navigating
    });
  }

  void _toggleAddMenu() {
    setState(() {
      _isAddMenuOpen = !_isAddMenuOpen;
    });
  }

  void _closeAddMenu() {
    setState(() {
      _isAddMenuOpen = false;
    });
  }

  void _onAddIncome() {
    _closeAddMenu();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddIncomeScreen()),
    ).then((result) {
      // Refresh home screen if transaction was added
      if (result == true) {
        setState(() {
          _refreshKey++; // Force rebuild of screens
        });
      }
    });
  }

  void _onAddExpense() {
    _closeAddMenu();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddExpenseScreen()),
    ).then((result) {
      // Refresh home screen if transaction was added
      if (result == true) {
        setState(() {
          _refreshKey++; // Force rebuild of screens
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main content screens
          IndexedStack(
            index: _currentIndex,
            children: _buildScreens(),
          ),
          
          // Add action menu overlay
          AddActionMenu(
            isVisible: _isAddMenuOpen,
            onAddIncome: _onAddIncome,
            onAddExpense: _onAddExpense,
            onClose: _closeAddMenu,
          ),
          
          // Bottom navigation bar (inside Stack for proper overlay behavior)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SizedBox(
              height: bottomBarHeight,
              child: CustomBottomBar(
                currentIndex: _currentIndex,
                onNavigationSelected: _onNavigationSelected,
              ),
            ),
          ),
          
          // Floating Add button (anchored above bottom bar)
          Positioned(
            right: 16,
            bottom: bottomBarHeight + 16,
            child: FloatingAddButton(
              isOpen: _isAddMenuOpen,
              onPressed: _toggleAddMenu,
            ),
          ),
        ],
      ),
    );
  }
}
