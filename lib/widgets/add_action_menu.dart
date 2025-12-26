import 'package:flutter/material.dart';

/// Add action menu with diagonal action buttons
/// Appears when center add button is tapped
class AddActionMenu extends StatelessWidget {
  final bool isVisible;
  final VoidCallback onAddIncome;
  final VoidCallback onAddExpense;
  final VoidCallback onClose;

  const AddActionMenu({
    super.key,
    required this.isVisible,
    required this.onAddIncome,
    required this.onAddExpense,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    if (!isVisible) return const SizedBox.shrink();

    return Stack(
      children: [
        // Semi-transparent overlay (covers entire screen)
        Positioned.fill(
          child: _DimOverlay(onTap: onClose),
        ),
        
        // Action buttons in STRICT orthogonal positions relative to Add button
        // Add button: 56px diameter at right:16, bottom:100
        // Action buttons: 52px diameter (smaller)
        
        // Income: DIRECTLY ABOVE - Same horizontal center, 60px spacing vertically
        // Math: right stays 16, bottom = 100 + 56 + 60 = 216
        Positioned(
          right: 16, // EXACT same as Add button (aligned vertically)
          bottom: 156, // Add bottom(100) + Add size(56) + spacing(-6)
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: isVisible ? 1.0 : 0.0,
            child: AnimatedScale(
              duration: const Duration(milliseconds: 200),
              scale: isVisible ? 1.0 : 0.0,
              child: _ActionButton(
                icon: Icons.arrow_upward,
                color: const Color(0xFF4CAF50), // Green
                onTap: onAddIncome,
              ),
            ),
          ),
        ),
        
        // Expense: DIRECTLY LEFT - Same vertical center, 60px spacing horizontally
        // Math: right = 16 + 56 + 60 = 132, bottom stays 100
        Positioned(
          right: 90, // Add right(16) + Add size(56) + spacing(60)
          bottom: 65 + 16, // EXACT same as Add button (aligned horizontally)
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: isVisible ? 1.0 : 0.0,
            child: AnimatedScale(
              duration: const Duration(milliseconds: 200),
              scale: isVisible ? 1.0 : 0.0,
              child: _ActionButton(
                icon: Icons.arrow_downward,
                color: const Color(0xFFF44336), // Red
                onTap: onAddExpense,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Semi-transparent dim overlay
class _DimOverlay extends StatelessWidget {
  final VoidCallback onTap;

  const _DimOverlay({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: 0.7,
        child: Container(
          color: Colors.black,
        ),
      ),
    );
  }
}

/// Individual action button (Income or Expense)
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String? label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 52, // Smaller than Add button (56px)
            height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 26, // Proportionally smaller
            ),
          ),
          if (label != null) ...[
            const SizedBox(height: 8),
            Text(
              label!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
