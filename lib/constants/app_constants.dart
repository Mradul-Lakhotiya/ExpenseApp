import 'package:flutter/material.dart';

/// App Constants
/// Centralized constant values used throughout the app

class AppConstants {
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double cardBorderRadius = 12.0;
  static const double iconSize = 24.0;
  static const double fabSize = 56.0;
  static const double bottomNavHeight = 65.0;

  // Text Sizes
  static const double largeHeaderSize = 32.0;
  static const double mediumHeaderSize = 24.0;
  static const double bodyTextSize = 16.0;
  static const double smallTextSize = 14.0;

  // Animation Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);

  // Graph Constants
  static const double graphBarWidth = 40.0;
  static const int graphMaxDataPoints = 12;
  static const int monthsInGraph = 6;

  // Storage Keys
  static const String transactionsKey = 'transactions';
  static const String recurringKey = 'recurring_transactions';
  static const String themeKey = 'theme_mode';
  static const String userNameKey = 'user_name';
  static const String firstLaunchKey = 'first_launch';

  // Default Values
  static const String defaultUserName = 'User';
  static const String defaultCurrency = '\$';

  // App Colors - Semantic colors that follow design philosophy
  static const Color incomeColor = Colors.green;
  static const Color expenseColor = Colors.red;

  // Theme-aware colors helpers
  static Color getTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black;
  }

  static Color getSecondaryTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.grey.shade400
        : Colors.grey.shade700;
  }

  static Color getCardColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.grey.shade900
        : Colors.white;
  }

  static Color getDividerColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.grey.shade800
        : Colors.grey.shade300;
  }

  static Color getBackgroundColor(BuildContext context) {
    return Theme.of(context).scaffoldBackgroundColor;
  }

  static Color getIconColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.grey.shade300
        : Colors.grey.shade700;
  }
}

/// Frequency Enum for recurring transactions
enum TransactionFrequency {
  daily,
  weekly,
  monthly,
  yearly,
}
