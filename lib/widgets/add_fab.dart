import 'package:flutter/material.dart';

/// Floating Add Button positioned at bottom-right corner
/// NOT using Flutter's FloatingActionButton
class FloatingAddButton extends StatelessWidget {
  final bool isOpen;
  final VoidCallback onPressed;

  const FloatingAddButton({
    super.key,
    required this.isOpen,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isDark ? Colors.white : Colors.black,
        ),
        child: AnimatedRotation(
          duration: const Duration(milliseconds: 300),
          turns: isOpen ? 0.125 : 0, // 45 degrees = 1/8 turn
          child: Icon(
            Icons.add,
            size: 28,
            color: isDark ? Colors.black : Colors.white,
          ),
        ),
      ),
    );
  }
}
