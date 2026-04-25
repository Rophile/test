// lib/providers/todo_provider.dart
// Menjembatani service dan UI
// Menyimpan state (loading, error, data) dan notifikasi widget

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo.dart';
import '../services/api_service.dart';

enum LoadingStatus { idle, loading, success, error }

class TodoProvider extends ChangeNotifier {
  final ApiService _apiService;

  static const String _lastCountKey = 'last_todo_count';

  List<Todo> _todos = [];
  LoadingStatus _status = LoadingStatus.idle;
  String _errorMessage = '';
  int _lastSavedCount = 0;
  String _searchQuery = '';
  String _selectedCategory = 'Semua';

  TodoProvider({ApiService? apiService})
    : _apiService = apiService ?? ApiService();

  // ── Getters ──────────────────────────────────────────────────────────────

  List<Todo> get todos => _filteredTodos;
  LoadingStatus get status => _status;
  String get errorMessage => _errorMessage;
  int get lastSavedCount => _lastSavedCount;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;

  bool get isLoading => _status == LoadingStatus.loading;
  bool get hasError => _status == LoadingStatus.error;
  bool get hasData => _status == LoadingStatus.success;

  int get availableCount => _todos.where((t) => t.completed).length;
  int get soldOutCount => _todos.where((t) => !t.completed).length;

  List<String> get categories {
    final cats = _todos.map((t) => t.category).toSet().toList()..sort();
    return ['Semua', ...cats];
  }

  List<Todo> get _filteredTodos {
    var result = _todos;

    if (_selectedCategory != 'Semua') {
      result = result.where((t) => t.category == _selectedCategory).toList();
    }

    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      result = result
          .where(
            (t) =>
                t.title.toLowerCase().contains(q) ||
                t.category.toLowerCase().contains(q),
          )
          .toList();
    }

    return result;
  }

  // ── Actions ───────────────────────────────────────────────────────────────

  /// Mengambil todos dari API dan memperbarui state
  Future<void> fetchTodos() async {
    _status = LoadingStatus.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      final result = await _apiService.getTodos();
      _todos = result;
      _status = LoadingStatus.success;

      // Simpan jumlah todo ke SharedPreferences
      await _saveLastCount(result.length);
    } catch (e) {
      _status = LoadingStatus.error;
      if (e is ApiException) {
        _errorMessage = e.message;
      } else {
        _errorMessage = 'Terjadi kesalahan yang tidak diketahui.';
      }
    } finally {
      notifyListeners();
    }
  }

  /// Memperbarui query pencarian
  void updateSearch(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  /// Memperbarui filter kategori
  void updateCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  /// Membaca jumlah todo terakhir dari SharedPreferences
  Future<void> loadLastCount() async {
    final prefs = await SharedPreferences.getInstance();
    _lastSavedCount = prefs.getInt(_lastCountKey) ?? 0;
    notifyListeners();
  }

  /// Menyimpan jumlah todo ke SharedPreferences
  Future<void> _saveLastCount(int count) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_lastCountKey, count);
    _lastSavedCount = count;
  }

  @override
  void dispose() {
    _apiService.dispose();
    super.dispose();
  }
}
