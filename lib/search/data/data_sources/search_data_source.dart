import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news/news/data/models/News.dart';
import 'package:news/news/data/models/news_responses.dart';
import 'package:news/shared/constants/api_constants.dart';

class SearchDataSource {
  Future<List<News>> searchNews(String query) async {
    final url = Uri.https(
      ApiConstants.baseUrl,
      ApiConstants.searchEndpoint,
      {
        'apiKey': ApiConstants.apiKey,
        'q': query,
        'sortBy': 'publishedAt',
      },
    );
    final response = await http.get(url);
    final Map<String, dynamic> jsonResponse = jsonDecode(response.body);

    if (response.statusCode == 200) {
      final newsResponse = NewsResponses.fromJson(jsonResponse);
      if (newsResponse.status == 'ok' && newsResponse.NewsList != null) {
        return newsResponse.NewsList!;
      }
    }
    throw Exception(jsonResponse['message'] ?? 'Failed to search news');
  }
}
