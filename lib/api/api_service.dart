import 'dart:convert';

import 'package:http/http.dart' as https;
import 'package:news/api/api_constants.dart';
import 'package:news/models/news_responses/news_responses.dart';

class ApiService {
  static Future<NewsResponses> getNews(String sourceId) async {
    final url = Uri.https(ApiConstants.baseUrl, ApiConstants.newsEndpoint, {
      'apiKey': ApiConstants.apiKey,
      'sources': sourceId,
    });
    final response = await https.get(url);
    final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
    return NewsResponses.fromJson(jsonResponse);
  }

  static Future<NewsResponses> searchNews(String query) async {
    final url = Uri.https(ApiConstants.baseUrl, ApiConstants.searchEndpoint, {
      'apiKey': ApiConstants.apiKey,
      'q': query,
      'sortBy': 'publishedAt',
    });
    final response = await https.get(url);
    final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
    return NewsResponses.fromJson(jsonResponse);
  }
}
