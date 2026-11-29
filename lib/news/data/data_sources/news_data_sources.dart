import 'dart:convert';

import 'package:http/http.dart' as https;
import 'package:news/news/data/models/news_responses.dart';
import 'package:news/shared/constants/api_constants.dart';

class NewsDataSources {
  Future<NewsResponses> getNews(String sourceId) async {
    final url = Uri.https(ApiConstants.baseUrl, ApiConstants.newsEndpoint, {
      'apiKey': ApiConstants.apiKey,
      'sources': sourceId,
    });
    final response = await https.get(url);
    final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
    return NewsResponses.fromJson(jsonResponse);
  }
}
