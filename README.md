# Expense Tracker App

A beautiful and intuitive expense tracking application built with Flutter. Track your income, expenses, and savings with interactive visualizations and dark mode support.

## 📱 Download APK

**[Download Latest APK](https://github.com/YOUR_USERNAME/ExpenseApp/releases/latest/download/expense-app.apk)**

---

## ✨ Features

### 💰 Home Screen
- **Monthly Expense Overview** - Large, easy-to-read expense total for the current month
- **Income Display** - Quick view of monthly income
- **6-Month Expense Graph** - Interactive line chart showing expense trends over 6 months
- **Month Navigation** - Swipe through months to view historical data
- **Transaction List** - Detailed list of all transactions for the selected month
- **Quick Add Menu** - Floating action button to quickly add income or expenses

### 📊 Analytics Screen
- **Total Savings** - Track your accumulated savings over time
- **Monthly Savings Bar Chart** - Visual comparison of income vs expenses per month
- **Category Breakdown** - See where your money is going with categorized expense summary
- **Percentage Bars** - Visual indicators showing expense distribution across categories

### ⚙️ Settings Screen
- **User Profile** - Display user name and avatar
- **Theme Switching** - Toggle between Light and Dark modes with persistence
- **Data Management** - Delete individual or multiple expenses and income entries
- **Multi-Select Delete** - Efficiently manage your transaction history

### 🎨 Design Features
- **Material Design 3** - Modern, clean interface following Material Design guidelines
- **Dark Mode** - Full dark mode support across all screens
- **Theme Persistence** - Your theme preference is saved and restored on app restart
- **Responsive UI** - Adapts to different screen sizes
- **Smooth Animations** - Polished transitions and interactions

---

## 🛠️ Technical Stack

### Framework & Language
- **Flutter** - Cross-platform UI framework
- **Dart** - Programming language

### Dependencies
- **shared_preferences** (^2.3.4) - Local data persistence for settings
- **intl** (^0.19.0) - Internationalization and date formatting
- **cupertino_icons** (^1.0.8) - iOS-style icons

### Architecture
- **Singleton Pattern** - TransactionService for centralized data management
- **StatefulWidget** - For interactive and stateful components
- **Provider Pattern** - Theme management and state updates
- **Service Layer** - Separation of business logic from UI

---

## 📁 Project Structure

```
lib/
├── constants/
│   └── app_constants.dart          # Theme-aware colors and constants
├── models/
│   ├── category.dart                # Category model with icons
│   └── transaction.dart             # Transaction model (income/expense)
├── screens/
│   ├── home/
│   │   ├── home_screen.dart
│   │   └── widgets/                 # Home page widgets
│   ├── analytics/
│   │   ├── analytics_screen.dart
│   │   └── widgets/                 # Analytics widgets
│   ├── settings/
│   │   ├── settings_screen.dart
│   │   ├── delete_expenses_screen.dart
│   │   ├── delete_income_screen.dart
│   │   └── widgets/                 # Settings sections
│   ├── add_expense_screen.dart
│   └── add_income_screen.dart
├── services/
│   └── transaction_service.dart     # Transaction management service
├── widgets/
│   ├── add_action_menu.dart         # Floating action menu
│   └── main_navigation.dart         # Bottom navigation
└── main.dart                        # App entry point
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- Android device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/ExpenseApp.git
   cd ExpenseApp
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Building APK

To build a release APK:

```bash
flutter build apk --release
```

The APK will be generated at: `build/app/outputs/flutter-apk/app-release.apk`

To build an app bundle for Play Store:

```bash
flutter build appbundle --release
```

---

## 🎯 Key Implementation Details

### Theme Management
- Dynamic theme switching using `ThemeMode`
- Theme preference saved with SharedPreferences
- App-wide theme updates using `setState` on root widget
- Theme-aware color helpers in `AppConstants` class

### Data Management
- In-memory transaction storage (no database yet)
- Singleton pattern for TransactionService
- CRUD operations for transactions
- Category-based expense tracking
- Monthly expense and income calculations

### UI Components
- Custom painters for graphs
- Reusable widget components
- Theme-aware colors throughout
- Material Design 3 components

---

## 🔮 Roadmap / Future Enhancements

- [ ] Database integration (SQLite/Hive)
- [ ] Recurring transactions support
- [ ] Budget setting and alerts
- [ ] Export data to CSV/PDF
- [ ] Multiple currency support
- [ ] Expense categories customization
- [ ] Cloud backup and sync
- [ ] Biometric authentication
- [ ] Expense photo attachments

---

## 🤝 Contributing

Feel free to fork this project and submit pull requests. All contributions are welcome!

---

## 📧 Contact

For questions or feedback, feel free to reach out or open an issue on GitHub.

---

**Made with ❤️ using Flutter**