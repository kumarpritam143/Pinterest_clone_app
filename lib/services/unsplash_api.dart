import 'package:dio/dio.dart';

class UnsplashApi {
  static const String _baseUrl = 'https://api.unsplash.com';
  static const String _accessKey =
      'gm3FGxzOljnPsMO7VV0O0UPrOYjCA0BAUOl6CDCXPJ4';

  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: _baseUrl,
      headers: {
        'Authorization': 'Client-ID $_accessKey',
        'Accept-Version': 'v1',
      },
    ),
  );

  /// 1️⃣ List Photos (Editorial Feed)
  static Future<List<dynamic>> fetchPhotos({
    int page = 1,
    int perPage = 10,
  }) async {
    final response = await _dio.get(
      '/photos',
      queryParameters: {
        'page': page,
        'per_page': perPage,
      },
    );

    return response.data as List<dynamic>;
  }

  /// 2️⃣ Get Single Photo by ID
  static Future<Map<String, dynamic>> fetchPhotoById(String id) async {
    final response = await _dio.get('/photos/$id');
    return Map<String, dynamic>.from(response.data);
  }

  /// 3️⃣ Get Random Photos
  static Future<dynamic> fetchRandomPhotos({
    int count = 1,
    String? query,
    String? orientation,
  }) async {
    final response = await _dio.get(
      '/photos/random',
      queryParameters: {
        'count': count,
        if (query != null) 'query': query,
        if (orientation != null) 'orientation': orientation,
      },
    );

    return response.data;
  }

  /// 4️⃣ Photo Statistics
  static Future<Map<String, dynamic>> fetchPhotoStats(String id) async {
    final response = await _dio.get('/photos/$id/statistics');
    return Map<String, dynamic>.from(response.data);
  }

  /// 5️⃣ Track Photo Download (IMPORTANT for Unsplash API rules)
  static Future<String> trackDownload(String id) async {
    final response = await _dio.get('/photos/$id/download');
    return response.data['url'];
  }

  /// 6️⃣ Search Photos
  static Future<Map<String, dynamic>> searchPhotos({
    required String query,
    int page = 1,
    int perPage = 10,
    String orderBy = 'relevant',
    String? color,
    String? orientation,
  }) async {
    final response = await _dio.get(
      '/search/photos',
      queryParameters: {
        'query': query,
        'page': page,
        'per_page': perPage,
        'order_by': orderBy,
        if (color != null) 'color': color,
        if (orientation != null) 'orientation': orientation,
      },
    );

    return Map<String, dynamic>.from(response.data);
  }

  /// 7️⃣ Search Collections
  static Future<Map<String, dynamic>> searchCollections({
    required String query,
    int page = 1,
    int perPage = 10,
  }) async {
    final response = await _dio.get(
      '/search/collections',
      queryParameters: {
        'query': query,
        'page': page,
        'per_page': perPage,
      },
    );

    return Map<String, dynamic>.from(response.data);
  }
}
