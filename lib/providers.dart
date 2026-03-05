import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'models/post.dart';

/// Провайдер для экземпляра Dio с базовую конфигурацией
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
  return dio;
});

/// FutureProvider для загрузки списка постов
final postsProvider = FutureProvider<List<Post>>((ref) async {
  final dio = ref.watch(dioProvider);

  try {
    final response = await dio.get('/posts');

    // Преобразуем JSON ответ в список объектов Post
    final posts = (response.data as List)
        .map((json) => Post.fromJson(json as Map<String, dynamic>))
        .toList();

    return posts;
  } catch (e) {
    throw Exception('Ошибка загрузки постов: $e');
  }
});
