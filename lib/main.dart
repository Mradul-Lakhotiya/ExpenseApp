import 'package:flutter/material.dart';
import 'package:expense_app/widgets/bottom_navigation.dart';
import 'package:expense_app/widgets/add_fab.dart';
import 'package:expense_app/widgets/add_action_menu.dart';
import 'package:expense_app/screens/home/home_screen.dart';
import 'package:expense_app/screens/analytics/analytics_screen.dart';
import 'package:expense_app/screens/settings/settings_screen.dart';

void main() {
  runApp(const ExpenseTrackerApp());
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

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
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.white,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.light,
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
  
  static const double bottomBarHeight = 65;

  final List<Widget> _screens = const [
    HomeScreen(),
    AnalyticsScreen(),
    SettingsScreen(),
  ];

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
    // TODO: Navigate to Add Income screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add Income - Coming soon')),
    );
  }

  void _onAddExpense() {
    _closeAddMenu();
    // TODO: Navigate to Add Expense screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add Expense - Coming soon')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main content screens
          IndexedStack(
            index: _currentIndex,
            children: _screens,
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
