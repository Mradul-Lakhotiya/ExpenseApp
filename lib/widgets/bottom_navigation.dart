import 'package:flutter/material.dart';

/// Custom bottom navigation bar with three navigation icons
/// NOT using Flutter's default BottomNavigationBar
class CustomBottomBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onNavigationSelected;

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    required this.onNavigationSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      height: 65,
      decoration: BoxDecoration(
        color: isDark ? Colors.black : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? Colors.white12 : Colors.black12,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          // Left: Analytics
          Expanded(
            child: _NavIcon(
              icon: Icons.bar_chart_outlined,
              activeIcon: Icons.bar_chart,
              isActive: currentIndex == 1,
              onTap: () => onNavigationSelected(1),
            ),
          ),
          
          // Center: Home
          Expanded(
            child: _NavIcon(
              icon: Icons.home_outlined,
              activeIcon: Icons.home,
              isActive: currentIndex == 0,
              onTap: () => onNavigationSelected(0),
            ),
          ),
          
          // Right: Settings
          Expanded(
            child: _NavIcon(
              icon: Icons.settings_outlined,
              activeIcon: Icons.settings,
              isActive: currentIndex == 2,
              onTap: () => onNavigationSelected(2),
            ),
          ),
        ],
      ),
    );
  }
}

/// Navigation icon widget
class _NavIcon extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final bool isActive;
  final VoidCallback onTap;

  const _NavIcon({
    required this.icon,
    required this.activeIcon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return InkWell(
      onTap: onTap,
      child: Icon(
        isActive ? activeIcon : icon,
        size: 26,
        color: isActive
            ? (isDark ? Colors.white : Colors.black)
            : (isDark ? Colors.white54 : Colors.black54),
      ),
    );
  }
}
