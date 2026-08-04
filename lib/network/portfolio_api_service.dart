import 'package:dio/dio.dart';
import '../models/project_model.dart';

class PortfolioApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  // Fetch posts from jsonplaceholder API and map to ProjectModel
  Future<List<ProjectModel>> fetchPosts() async {
    try {
      final response = await _dio.get('/posts');
      if (response.statusCode == 200) {
        final data = response.data;
        return (data as List).map<ProjectModel>((item) => ProjectModel(
          id: item['id'],
          title: item['title'],
          description: item['body'],
          category: 'API Post',
          techStack: ['REST API', 'Dio', 'Flutter'],
        )).toList();
      } else {
        throw Exception('Failed to load posts');
      }
    } catch (e) {
      rethrow;
    }
  }
}
