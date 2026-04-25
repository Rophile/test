// lib/widgets/stats_banner.dart
// Banner statistik di bagian atas HomeScreen

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class StatsBanner extends StatelessWidget {
  final int totalItems;
  final int availableItems;
  final int soldOutItems;
  final int lastSavedCount;

  const StatsBanner({
    super.key,
    required this.totalItems,
    required this.availableItems,
    required this.soldOutItems,
    required this.lastSavedCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF9E8EE),
            Color(0xFFFDF3E3),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.goldLight.withOpacity(0.5)),
      ),
      child: Row(
        children: [
          _buildStat('Total', totalItems.toString(), '🛍️'),
          _buildDivider(),
          _buildStat('Tersedia', availableItems.toString(), '✅'),
          _buildDivider(),
          _buildStat('Habis', soldOutItems.toString(), '🚫'),
          if (lastSavedCount > 0) ...[
            _buildDivider(),
            _buildStat('Terakhir', lastSavedCount.toString(), '💾'),
          ],
        ],
      ),
    );
  }

  Widget _buildStat(String label, String value, String emoji) {
    return Expanded(
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 9,
              color: AppTheme.textLight,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 36,
      width: 1,
      color: AppTheme.roseLight.withOpacity(0.5),
    );
  }
}
