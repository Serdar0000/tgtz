import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/posts_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(
    // Оборачиваем приложение в ProviderScope для использования Riverpod
    const ProviderScope(
      child: MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Posts App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const PostsScreen(),
    );
  }
}
