import 'dart:convert';

import 'package:http/http.dart' as https;
import 'package:news/news/data/models/News.dart';
import 'package:news/news/data/models/news_responses.dart';
import 'package:news/shared/constants/api_constants.dart';

class NewsDataSources {
  Future<List<News>> getNews(String sourceId) async {
    final url = Uri.https(ApiConstants.baseUrl, ApiConstants.newsEndpoint, {
      'apiKey': ApiConstants.apiKey,
      'sources': sourceId,
    });
    final response = await https.get(url);
    final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
    final newsrespones = NewsResponses.fromJson(jsonResponse);
    if (newsrespones.status == 'ok' && newsrespones.NewsList != null) {
      return newsrespones.NewsList!;
    } else {
      throw Exception('Failed to load news');
    }
  }
}
