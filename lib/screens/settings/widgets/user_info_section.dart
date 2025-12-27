import 'package:flutter/material.dart';
import 'package:expense_app/constants/app_constants.dart';

/// User Information Section
/// Top section of Settings page providing user context
/// Read-only display with avatar and username
class UserInfoSection extends StatelessWidget {
  final String userName;

  const UserInfoSection({
    super.key,
    this.userName = 'User',
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Row(
        children: [
          // Circular avatar with initials
          CircleAvatar(
            radius: 32,
            backgroundColor: isDark ? Colors.grey[700] : Colors.grey[300],
            child: Text(
              _getInitials(userName),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Username and subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Personal profile',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppConstants.getSecondaryTextColor(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.isEmpty) return 'U';
    if (parts.length == 1) {
      return parts[0].isNotEmpty ? parts[0][0].toUpperCase() : 'U';
    }
    return (parts[0][0] + parts[parts.length - 1][0]).toUpperCase();
  }
}
