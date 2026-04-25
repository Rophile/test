// lib/screens/detail_screen.dart
// Halaman detail produk aksesori
// StatelessWidget — tidak mengandung logika bisnis

import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../theme/app_theme.dart';

class DetailScreen extends StatelessWidget {
  final Todo todo;

  const DetailScreen({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.creamBg,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context),
          SliverToBoxAdapter(child: _buildContent(context)),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(context),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 280,
      pinned: true,
      backgroundColor: AppTheme.creamBg,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppTheme.rosePrimary.withOpacity(0.15),
                blurRadius: 8,
              ),
            ],
          ),
          child: const Icon(
            Icons.arrow_back_ios_rounded,
            color: AppTheme.textDark,
            size: 18,
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(background: _buildHeroImage()),
    );
  }

  Widget _buildHeroImage() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: todo.completed
              ? [const Color(0xFFFDF0D5), const Color(0xFFF9E4EB)]
              : [const Color(0xFFEDE8F5), const Color(0xFFF9E4EB)],
        ),
      ),
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            top: -20,
            right: -20,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.roseLight.withOpacity(0.2),
              ),
            ),
          ),
          Positioned(
            bottom: 20,
            left: -30,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.goldLight.withOpacity(0.25),
              ),
            ),
          ),
          // Main emoji
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                Text(todo.categoryEmoji, style: const TextStyle(fontSize: 80)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    todo.category,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppTheme.roseDark,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // ID badge
          Positioned(
            top: 50,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '#${todo.id.toString().padLeft(3, '0')}',
                style: const TextStyle(
                  fontSize: 11,
                  color: AppTheme.textMid,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title + stock
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildTitle()),
              const SizedBox(width: 12),
              _buildStockBadge(),
            ],
          ),
          const SizedBox(height: 4),
          _buildPrice(),
          const SizedBox(height: 20),
          _buildDivider(),
          const SizedBox(height: 20),
          _buildInfoSection(),
          const SizedBox(height: 20),
          _buildDivider(),
          const SizedBox(height: 20),
          _buildDescriptionSection(),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    final displayTitle = todo.title
        .split(' ')
        .map((w) => w.isEmpty ? '' : '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');

    return Text(
      displayTitle,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppTheme.textDark,
        height: 1.3,
        letterSpacing: 0.2,
      ),
    );
  }

  Widget _buildPrice() {
    return Text(
      todo.price,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: AppTheme.goldAccent,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildStockBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: todo.completed
            ? AppTheme.successGreen.withOpacity(0.12)
            : AppTheme.errorRed.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: todo.completed
              ? AppTheme.successGreen.withOpacity(0.4)
              : AppTheme.errorRed.withOpacity(0.3),
        ),
      ),
      child: Column(
        children: [
          Text(
            todo.completed ? '✅' : '🚫',
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 2),
          Text(
            todo.stockStatus,
            style: TextStyle(
              fontSize: 10,
              color: todo.completed ? AppTheme.successGreen : AppTheme.errorRed,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            AppTheme.roseLight.withOpacity(0.5),
            Colors.transparent,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Detail Produk',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppTheme.textDark,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 12),
        _buildInfoRow('🏷️', 'Kategori', todo.category),
        _buildInfoRow(
          '🔢',
          'Kode Produk',
          '#${todo.id.toString().padLeft(3, '0')}',
        ),
        _buildInfoRow(
          '📦',
          'Status',
          todo.completed ? 'Stok Tersedia' : 'Stok Habis',
        ),
        _buildInfoRow('👤', 'Koleksi', 'Koleksi ${todo.userId}'),
      ],
    );
  }

  Widget _buildInfoRow(String emoji, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 10),
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: const TextStyle(fontSize: 13, color: AppTheme.textLight),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                color: AppTheme.textDark,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection() {
    final descriptions = [
      'Dibuat dengan bahan premium berkualitas tinggi yang tahan lama dan nyaman dipakai sehari-hari. Cocok untuk berbagai kesempatan.',
      'Material pilihan yang ramah kulit, aman untuk semua jenis kulit sensitif. Desain yang elegan dan modern.',
      'Aksesori cantik yang bisa mempercantik penampilan kapan saja. Hadiah sempurna untuk orang-orang tersayang.',
      'Koleksi terbaru dari Rophile dengan detail yang indah dan presisi tinggi. Limited edition!',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Deskripsi',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppTheme.textDark,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          descriptions[todo.id % descriptions.length],
          style: const TextStyle(
            fontSize: 13,
            color: AppTheme.textMid,
            height: 1.7,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      decoration: BoxDecoration(
        color: AppTheme.creamBg,
        border: Border(
          top: BorderSide(color: AppTheme.roseLight.withOpacity(0.4)),
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.rosePrimary.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Wishlist button
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      const Text('🩷'),
                      const SizedBox(width: 8),
                      Text(
                        'Ditambahkan ke wishlist!',
                        style: const TextStyle(color: AppTheme.textDark),
                      ),
                    ],
                  ),
                  backgroundColor: AppTheme.creamCard,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.roseLight),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.rosePrimary.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Center(
                child: Text('🩷', style: TextStyle(fontSize: 22)),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Add to cart button
          Expanded(
            child: GestureDetector(
              onTap: todo.completed
                  ? () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Row(
                            children: [
                              const Text('🛍️'),
                              const SizedBox(width: 8),
                              const Text(
                                'Berhasil ditambahkan ke keranjang!',
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                          backgroundColor: AppTheme.rosePrimary,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    }
                  : null,
              child: Container(
                height: 52,
                decoration: BoxDecoration(
                  gradient: todo.completed
                      ? const LinearGradient(
                          colors: [AppTheme.rosePrimary, AppTheme.roseDark],
                        )
                      : null,
                  color: todo.completed
                      ? null
                      : AppTheme.textLight.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: todo.completed
                      ? [
                          BoxShadow(
                            color: AppTheme.rosePrimary.withOpacity(0.35),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : [],
                ),
                child: Center(
                  child: Text(
                    todo.completed
                        ? '🛒  Tambah ke Keranjang'
                        : '😔  Stok Habis',
                    style: TextStyle(
                      color: todo.completed ? Colors.white : AppTheme.textLight,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
