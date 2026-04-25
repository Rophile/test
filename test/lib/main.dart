// lib/main.dart
// Entry point aplikasi Rophile
// Inisialisasi Provider dan SharedPreferences

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'providers/todo_provider.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  // Diperlukan sebelum plugin platform digunakan sebelum runApp
  WidgetsFlutterBinding.ensureInitialized();

  // Set orientasi portrait only untuk tampilan optimal
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set status bar style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  // Buat provider dan muat data terakhir dari SharedPreferences sebelum runApp
  final todoProvider = TodoProvider();
  await todoProvider.loadLastCount();

  runApp(
    // Inisialisasi ChangeNotifierProvider di root widget tree
    ChangeNotifierProvider<TodoProvider>.value(
      value: todoProvider,
      child: const RophileApp(),
    ),
  );
}

class RophileApp extends StatelessWidget {
  const RophileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rophile',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: HomeScreen(),
    );
  }
}
