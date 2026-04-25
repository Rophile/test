// lib/widgets/todo_card.dart
// Komponen UI kartu produk aksesori
// Menerima satu objek Todo lewat konstruktor — tidak bergantung pada provider

import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../theme/app_theme.dart';

class TodoCard extends StatelessWidget {
  final Todo todo;
  final VoidCallback? onTap;

  const TodoCard({
    super.key,
    required this.todo,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.creamCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: todo.completed
                ? AppTheme.goldLight
                : AppTheme.roseLight.withOpacity(0.5),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppTheme.rosePrimary.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Gambar / Emoji Area ──
            _buildImageArea(),
            // ── Info Area ──
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCategoryBadge(),
                  const SizedBox(height: 6),
                  _buildTitle(),
                  const SizedBox(height: 8),
                  _buildFooter(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageArea() {
    return Container(
      height: 110,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: todo.completed
              ? [
                  AppTheme.goldLight.withOpacity(0.4),
                  AppTheme.roseLight.withOpacity(0.3),
                ]
              : [
                  AppTheme.roseLight.withOpacity(0.3),
                  AppTheme.textLight.withOpacity(0.15),
                ],
        ),
      ),
      child: Stack(
        children: [
          // Decorative dots
          Positioned(
            top: 8,
            right: 10,
            child: _buildDot(6, AppTheme.goldLight.withOpacity(0.6)),
          ),
          Positioned(
            top: 20,
            right: 22,
            child: _buildDot(4, AppTheme.roseLight.withOpacity(0.8)),
          ),
          // Main emoji
          Center(
            child: Text(
              todo.categoryEmoji,
              style: const TextStyle(fontSize: 40),
            ),
          ),
          // ID badge
          Positioned(
            top: 8,
            left: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.75),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '#${todo.id.toString().padLeft(3, '0')}',
                style: const TextStyle(
                  fontSize: 10,
                  color: AppTheme.textMid,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Widget _buildCategoryBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppTheme.rosePrimary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        todo.category,
        style: const TextStyle(
          fontSize: 10,
          color: AppTheme.roseDark,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildTitle() {
    // Kapitalisasi nama produk agar terlihat lebih menarik
    final displayTitle = _toTitleCase(todo.title);
    return Text(
      displayTitle,
      style: const TextStyle(
        fontSize: 12,
        color: AppTheme.textDark,
        fontWeight: FontWeight.w500,
        height: 1.3,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          todo.price,
          style: const TextStyle(
            fontSize: 12,
            color: AppTheme.goldAccent,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.3,
          ),
        ),
        _buildStockChip(),
      ],
    );
  }

  Widget _buildStockChip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: todo.completed
            ? AppTheme.successGreen.withOpacity(0.12)
            : AppTheme.errorRed.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: todo.completed
              ? AppTheme.successGreen.withOpacity(0.4)
              : AppTheme.errorRed.withOpacity(0.3),
          width: 0.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(
              color: todo.completed ? AppTheme.successGreen : AppTheme.errorRed,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            todo.stockStatus,
            style: TextStyle(
              fontSize: 9,
              color: todo.completed ? AppTheme.successGreen : AppTheme.errorRed,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _toTitleCase(String text) {
    return text
        .split(' ')
        .map((word) => word.isEmpty
            ? ''
            : '${word[0].toUpperCase()}${word.substring(1)}')
        .join(' ');
  }
}
