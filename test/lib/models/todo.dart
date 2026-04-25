// lib/models/todo.dart
// Representasi data Todo dari JSONPlaceholder API
// Disesuaikan dengan konteks aksesori Rophile

class Todo {
  final int id;
  final int userId;
  final String title;
  final bool completed;

  const Todo({
    required this.id,
    required this.userId,
    required this.title,
    required this.completed,
  });

  // Kategori aksesori berdasarkan userId
  String get category {
    const categories = [
      'Gelang',
      'Kalung',
      'Anting',
      'Cincin',
      'Keychain',
      'Bando',
      'Jepit Rambut',
      'Bros',
      'Anklet',
      'Charm',
    ];
    return categories[(userId - 1) % categories.length];
  }

  // Emoji aksesori berdasarkan kategori
  String get categoryEmoji {
    const emojis = {
      'Gelang': '📿',
      'Kalung': '💎',
      'Anting': '✨',
      'Cincin': '💍',
      'Keychain': '🔑',
      'Bando': '🎀',
      'Jepit Rambut': '🌸',
      'Bros': '🦋',
      'Anklet': '🌙',
      'Charm': '⭐',
    };
    return emojis[category] ?? '💫';
  }

  // Harga fiktif berdasarkan id
  String get price {
    final prices = [
      'Rp 45.000',
      'Rp 75.000',
      'Rp 95.000',
      'Rp 120.000',
      'Rp 35.000',
      'Rp 55.000',
      'Rp 65.000',
      'Rp 85.000',
      'Rp 110.000',
      'Rp 150.000',
    ];
    return prices[id % prices.length];
  }

  // Status stok berdasarkan completed
  String get stockStatus => completed ? 'Tersedia' : 'Habis';

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'] as int,
      userId: json['userId'] as int,
      title: json['title'] as String,
      completed: json['completed'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'completed': completed,
    };
  }

  @override
  String toString() =>
      'Todo(id: $id, userId: $userId, title: $title, completed: $completed)';
}
