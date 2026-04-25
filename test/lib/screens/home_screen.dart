// lib/screens/home_screen.dart
// Halaman utama — membaca state dari provider, merender UI yang sesuai
// Menggunakan StatelessWidget karena state dikelola Provider

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/todo_card.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';
import '../widgets/stats_banner.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Gunakan context.read untuk memanggil method (bukan subscribe)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TodoProvider>().fetchTodos();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.creamBg,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          // context.watch untuk subscribe perubahan state
          SliverToBoxAdapter(
            child: _buildBody(context.watch<TodoProvider>()),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 140,
      floating: false,
      pinned: true,
      backgroundColor: AppTheme.creamBg,
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFF9E4EB), AppTheme.creamBg],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Text('✨', style: TextStyle(fontSize: 22)),
                      const SizedBox(width: 8),
                      RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Rophile',
                              style: TextStyle(
                                fontFamily: 'Georgia',
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textDark,
                                letterSpacing: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Text(
                    'Aksesori lucu untuk hari-harimu 🌸',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.textMid,
                      letterSpacing: 0.3,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: _buildSearchBar(),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      color: AppTheme.creamBg,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Consumer<TodoProvider>(
        builder: (context, provider, _) {
          return TextField(
            controller: _searchController,
            onChanged: provider.updateSearch,
            decoration: InputDecoration(
              hintText: 'Cari aksesori...',
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: AppTheme.textLight,
                size: 20,
              ),
              suffixIcon: _searchController.text.isNotEmpty
                  ? GestureDetector(
                      onTap: () {
                        _searchController.clear();
                        provider.updateSearch('');
                      },
                      child: const Icon(Icons.close_rounded,
                          color: AppTheme.textLight, size: 18),
                    )
                  : null,
            ),
          );
        },
      ),
    );
  }

  // ── Three-state UI: loading / error / data ────────────────────────────────
  Widget _buildBody(TodoProvider provider) {
    if (provider.isLoading) {
      return _buildLoadingState();
    }
    if (provider.hasError) {
      return _buildErrorState(provider);
    }
    if (provider.hasData) {
      return _buildDataState(provider);
    }
    return const SizedBox.shrink();
  }

  Widget _buildLoadingState() {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.7,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const LoadingWidget(),
          const SizedBox(height: 40),
          // Shimmer grid preview
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),
              itemCount: 4,
              itemBuilder: (_, __) => const ShimmerCard(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(TodoProvider provider) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.6,
      child: Center(
        child: RophileErrorWidget(
          message: provider.errorMessage,
          onRetry: () => context.read<TodoProvider>().fetchTodos(),
        ),
      ),
    );
  }

  Widget _buildDataState(TodoProvider provider) {
    return Column(
      children: [
        // Stats banner
        StatsBanner(
          totalItems: provider.todos.length,
          availableItems: provider.availableCount,
          soldOutItems: provider.soldOutCount,
          lastSavedCount: provider.lastSavedCount,
        ),
        // Kategori chips
        _buildCategoryChips(provider),
        // Grid produk
        if (provider.todos.isEmpty)
          _buildEmptyState()
        else
          _buildProductGrid(provider),
      ],
    );
  }

  Widget _buildCategoryChips(TodoProvider provider) {
    return SizedBox(
      height: 48,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        itemCount: provider.categories.length,
        itemBuilder: (context, index) {
          final cat = provider.categories[index];
          final isSelected = provider.selectedCategory == cat;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => context.read<TodoProvider>().updateCategory(cat),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.rosePrimary : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? AppTheme.rosePrimary
                        : AppTheme.roseLight,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppTheme.rosePrimary.withOpacity(0.25),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : [],
                ),
                child: Text(
                  cat,
                  style: TextStyle(
                    fontSize: 12,
                    color:
                        isSelected ? Colors.white : AppTheme.textMid,
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductGrid(TodoProvider provider) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.68,
        ),
        itemCount: provider.todos.length,
        itemBuilder: (context, index) {
          final todo = provider.todos[index];
          return TodoCard(
            todo: todo,
            onTap: () {
              // Navigasi ke DetailScreen dengan MaterialPageRoute
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailScreen(todo: todo),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.all(48),
      child: Column(
        children: const [
          Text('🔍', style: TextStyle(fontSize: 40)),
          SizedBox(height: 12),
          Text(
            'Produk tidak ditemukan',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.textMid,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Coba kata kunci atau kategori lain',
            style: TextStyle(fontSize: 13, color: AppTheme.textLight),
          ),
        ],
      ),
    );
  }
}
